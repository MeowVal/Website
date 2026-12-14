<script setup lang="ts">
import { onMounted, ref } from 'vue'
// Shader imports
import vert from '@/shaders/webGL/w1p4.vert?raw'
import frag from '@/shaders/webGL/w1p4.frag?raw'

// WebGL utils
import WebGLUtils from '@/lib/webGL/webgl2-utils.js'
import MV from '@/lib/webGL/MV.js'

const canvasRef = ref<HTMLCanvasElement | null>(null)

onMounted(() => {
  const canvas = canvasRef.value!
  const glContext = canvas.getContext('webgl2');
  if (!glContext) {
    console.error("WebGL2 is not available on this browser/device.");
    return;
  }
  const gl: WebGL2RenderingContext = glContext;  const program = WebGLUtils.createProgramFromSources(gl, [vert, frag])
  if (!program) {
    throw new Error("Shader program failed to compile/link")
  }
  gl.useProgram(program)
  gl.clearColor(0.3921, 0.5843, 0.9294, 1.0);


  const vertices = [MV.vec2(0.5, 0.5), MV.vec2(-0.5, 0.5), MV.vec2(-0.5, -0.5),
    MV.vec2(0.5, 0.5), MV.vec2(-0.5, -0.5), MV.vec2(0.5, -0.5)];
  const colours = [MV.vec4(1.0, 1.0, 1.0, 1.0), MV.vec4(1.0, 1.0, 1.0, 1.0), MV.vec4(1.0, 1.0, 1.0, 1.0), MV.vec4(1.0, 1.0, 1.0, 1.0), MV.vec4(1.0, 1.0, 1.0, 1.0), MV.vec4(1.0, 1.0, 1.0, 1.0)];
  const numVertices = vertices.length;
  const vBuffer = gl.createBuffer();
  gl.bindBuffer(gl.ARRAY_BUFFER, vBuffer);
  gl.bufferData(gl.ARRAY_BUFFER, MV.flatten(vertices), gl.STATIC_DRAW);

  const vPosition = gl.getAttribLocation(program, "a_Position");
  gl.vertexAttribPointer(vPosition, 2, gl.FLOAT, false, 0, 0);
  gl.enableVertexAttribArray(vPosition);

  const cBuffer = gl.createBuffer();
  gl.bindBuffer(gl.ARRAY_BUFFER, cBuffer);
  gl.bufferData(gl.ARRAY_BUFFER, MV.flatten(colours), gl.STATIC_DRAW);

  const vColour = gl.getAttribLocation(program, "a_Color");
  gl.vertexAttribPointer(vColour, 4, gl.FLOAT, false, 0, 0);
  gl.enableVertexAttribArray(vColour);

  const thetaLoc = gl.getUniformLocation(program, "theta");
  let theta = 0.0;

  function render(){
    setTimeout(function() {
      requestAnimationFrame(render);
      gl.clear(gl.COLOR_BUFFER_BIT);
      theta += 0.1;
      gl.uniform1f(thetaLoc, theta);
      gl.drawArrays(gl.TRIANGLES, 0, numVertices);
    },33)
  }
  render();
})
document.title = "CatKatNya - w1p4"

</script>

<template>
  <div class="worksheet">
    <canvas ref="canvasRef" width="512" height="512">
      Your browser does not support HTML5 canvas.
    </canvas>
  </div>
</template>

<style scoped>
canvas {
  border: 1px solid #444;
}
</style>
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FE460A3815
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 10:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hrsX5hql;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=MUaUi4Ok
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=esVl5ebpZR/sLpYvbzsGFXMkSq7mLaUIdBzQ+0vvuEY=; b=hrsX5hqlqr2J3cRNP5CAdhY/P4
	kzjJG+PL7azev2KOZ3XaLfs1VgArV7K32YX7YxawH0qsngxCd0DqGjkwO1fwKGB558dOn/VbDodVj
	p0mmRhDbWxaxsjvgXsblFUKy1xv59PYRyuPrkmEKKMElJr87Z4cgQWp6hafVaz1J3NYnTQLyJcqsi
	pp8bOG5q3WSLegawZxbkhoB93diRPIuAHhZ8a6ePl7zObdfRdAI1u4QVO0KwEcrTUQSTTDqgrUWMR
	gnCdOKNT9Ts7Q7LxHt/f765vRpcLWTKo25qNFUAnArtWhwSPOntcng1webOAHhUYaD8Sop171XNnL
	jBhNwfEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmQf-0000000DRIj-2TMZ;
	Wed, 16 Dec 2026 10:40:13 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmQT-0000000DRCa-1cqU;
	Wed, 16 Dec 2026 10:40:03 +0000
X-UUID: 0837ba9af93d11f1a170bf5142e12a73-20261216
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=esVl5ebpZR/sLpYvbzsGFXMkSq7mLaUIdBzQ+0vvuEY=;
	b=MUaUi4OkqKLwDvtx0vCDTa5jJbhVYs2Dk7DfujbXVz2Pjvms05ew/NrBd+1yU9cMyOMKjay1Gz+HSTIRh4vvJBoQ8aABjOXomAjMsXmaLkJPRRSVViWQjyn6LkXHP9zZtW8faRPHFSv04TJc5JGuCruEkqgK/oPvWWMV6fqNE6U=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:53b06e2b-f882-46e2-ac1d-8b571ec29f76,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:d508dfcc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0837ba9af93d11f1a170bf5142e12a73-20261216
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <justin.yeh@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 919278850; Wed, 16 Dec 2026 03:39:55 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 18:39:52 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 16 Dec 2026 18:39:52 +0800
From: Justin Yeh <justin.yeh@mediatek.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <Project_Global_Chrome_Upstream_Group@mediatek.com>,
	<linux-media@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Justin Yeh <justin.yeh@mediatek.com>
Subject: [PATCH v8 5/5] media: docs: Document the MediaTek AIE driver and its metadata format
Date: Wed, 16 Dec 2026 18:39:08 +0800
Message-ID: <20261216103924.1202381-6-justin.yeh@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261216103924.1202381-1-justin.yeh@mediatek.com>
References: <20261216103924.1202381-1-justin.yeh@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_024001_437940_8EE68F9F 
X-CRM114-Status: GOOD (  26.99  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the MT8188 AIE driver and the layout of the
V4L2_META_FMT_MTFD_RESULT metadata buffer, including the request/control
sequence userspace has to follow.

Signed-off-by: Justin Yeh <justin.yeh@mediatek.com>

---
 .../userspace-api/media/drivers/index.rst     |  1 +
 .../userspace-api/media/drivers/mtk-aie.rst   | 58 ++++++++++++
 .../userspace-api/media/v4l/meta-formats.rst  |  1 +
 .../media/v4l/metafmt-mtk-aie.rst             | 88 +++++++++++++++++++
 4 files changed, 148 insertions(+)
 create mode 100644 Documentation/userspace-api/media/drivers/mtk-aie.rst
 create mode 100644 Documentation/userspace-api/media/v4l/metafmt-mtk-aie.rst

diff --git a/Documentation/userspace-api/media/drivers/index.rst b/Documentation/userspace-api/media/drivers/index.rst
index 8d2c489b8453..5b8739866926 100644
--- a/Documentation/userspace-api/media/drivers/index.rst
+++ b/Documentation/userspace-api/media/drivers/index.rst
@@ -34,6 +34,7 @@ For more details see the file COPYING in the source distribution of Linux.
 	dw100
 	imx-uapi
 	mali-c55
+	mtk-aie
 	max2175
 	npcm-video
 	omap3isp-uapi
diff --git a/Documentation/userspace-api/media/drivers/mtk-aie.rst b/Documentation/userspace-api/media/drivers/mtk-aie.rst
new file mode 100644
index 000000000000..efb12b2f11b5
--- /dev/null
+++ b/Documentation/userspace-api/media/drivers/mtk-aie.rst
@@ -0,0 +1,58 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _mtk-aie-driver:
+
+====================================
+MediaTek AI Engine (AIE) driver
+====================================
+
+The AIE is a hardware accelerator found in the MT8188 SoC that performs
+face detection, facial landmark detection and face attribute analysis.
+
+The ``mtk-aie`` driver exposes the AIE as a V4L2 memory-to-memory device.
+It is a video node, not a sub-device: the driver creates a media device
+with the two queues of the mem2mem device only. The graph contains a single
+video node with an output queue (the image to analyse) and a metadata
+capture queue (the result), and no external entity.
+
+Output queue
+	Accepts raw images up to 4096x4096 pixels in ``V4L2_PIX_FMT_NV12``,
+	``V4L2_PIX_FMT_NV12M``, ``V4L2_PIX_FMT_NV16M``, ``V4L2_PIX_FMT_NV61M``,
+	``V4L2_PIX_FMT_YUYV``, ``V4L2_PIX_FMT_YVYU``, ``V4L2_PIX_FMT_UYVY``,
+	``V4L2_PIX_FMT_VYUY`` or ``V4L2_PIX_FMT_GREY``.
+
+Capture queue
+	Metadata of format ``V4L2_META_FMT_MTFD_RESULT``. See
+	:ref:`v4l2-meta-fmt-mtk-aie` for the layout of the result buffer.
+
+The device is driven with the media request API. The parameters of a frame
+are attached to its request, so several frames can be in flight with
+different parameters. See :ref:`v4l2-meta-fmt-mtk-aie` for the control
+identifiers and the userspace sequence.
+
+The driver implements three operation modes, selected per request through
+``V4L2_CID_MTK_AIE_PARAM``:
+
+Face detection (``V4L2_MTK_AIE_MODE_FD``)
+	Locates faces in the image. The image is rescaled into one to three
+	pyramid levels so that faces of different sizes are found; the result
+	reports the faces per level.
+
+Face attribute analysis (``V4L2_MTK_AIE_MODE_ATTR``)
+	Classifies a face and reports age, gender, race and an "is indian"
+	result. The engine reports one value per output channel; the region of
+	interest, padding and rotation are honoured here too, and only the
+	pyramid layout is specific to face detection.
+
+Facial landmark detection (``V4L2_MTK_AIE_MODE_FLD``)
+	Locates eleven landmarks on each of the faces found by a previous face
+	detection run. The faces are passed in ``v4l2_mtk_aie_param.fld_input``.
+	This mode is available only on hardware variants that support it.
+
+Test tools
+==========
+
+The driver can be exercised with a small userspace program that sets
+``V4L2_CID_MTK_AIE_INIT``, queues a raw image and a metadata buffer in a
+request and prints the faces that come back. No such program is shipped
+with the kernel.
diff --git a/Documentation/userspace-api/media/v4l/meta-formats.rst b/Documentation/userspace-api/media/v4l/meta-formats.rst
index b5455229837e..3b17b66869f0 100644
--- a/Documentation/userspace-api/media/v4l/meta-formats.rst
+++ b/Documentation/userspace-api/media/v4l/meta-formats.rst
@@ -18,6 +18,7 @@ These formats are used for the :ref:`metadata` interface only.
     metafmt-d4xx
     metafmt-generic
     metafmt-intel-ipu3
+    metafmt-mtk-aie
     metafmt-pisp-be
     metafmt-pisp-fe
     metafmt-rkisp1
diff --git a/Documentation/userspace-api/media/v4l/metafmt-mtk-aie.rst b/Documentation/userspace-api/media/v4l/metafmt-mtk-aie.rst
new file mode 100644
index 000000000000..5a12a31d3834
--- /dev/null
+++ b/Documentation/userspace-api/media/v4l/metafmt-mtk-aie.rst
@@ -0,0 +1,88 @@
+.. SPDX-License-Identifier: GPL-2.0
+.. c:namespace:: V4L
+
+.. _v4l2-meta-fmt-mtk-aie:
+
+*******************************************
+V4L2_META_FMT_MTFD_RESULT ('MTfd')
+*******************************************
+
+MediaTek AI Engine Results
+==========================
+
+The MediaTek AI Engine (AIE) is a hardware accelerator for face detection,
+facial landmark detection and face attribute analysis. The driver exposes it
+as a memory-to-memory device: the image to analyse is queued on the output
+queue and the result is returned on the capture queue as metadata.
+
+The capture buffer must be at least ``sizeof(struct v4l2_mtk_aie_result)``
+bytes, as reported by the ``V4L2_META_FMT_MTFD_RESULT`` metadata format. The
+buffer contains a single instance of that structure, defined in
+``linux/mtk_aie_v4l2_controls.h``.
+
+Because the hardware works in one operation mode at a time, only the member
+of the union corresponding to the mode of the run is filled in. The other
+members are not meaningful.
+
+.. code-block:: c
+
+	struct v4l2_mtk_aie_result *result = (struct v4l2_mtk_aie_result *)buffer;
+
+Requests and parameters
+=======================
+
+The driver uses the media request API. The per-frame parameters are carried
+by two request controls, defined in ``linux/mtk_aie_v4l2_controls.h``:
+
+``V4L2_CID_MTK_AIE_INIT``
+	One-time engine setup, a ``struct v4l2_mtk_aie_init``. It bounds the
+	pyramid size and sets the face detection threshold. It is a compound
+	U32 control, so it is set with :c:func:`VIDIOC_S_EXT_CTRLS` and takes
+	effect when streaming starts, not per request.
+
+``V4L2_CID_MTK_AIE_PARAM``
+	Per-frame parameters, a ``struct v4l2_mtk_aie_param``. It selects the
+	operation mode and, for face detection, the region of interest,
+	rotation, padding and pyramid layout.
+
+Both are ``V4L2_CTRL_TYPE_U32`` compound controls, so the payload is passed
+in ``v4l2_ext_control.string``.
+
+A typical userspace sequence is:
+
+1. Allocate a request with ``MEDIA_IOC_REQUEST_ALLOC``.
+2. Queue the output (image) buffer with ``VIDIOC_QBUF``, passing the
+   request file descriptor. The capture buffer is queued normally.
+3. Set ``V4L2_CID_MTK_AIE_PARAM`` on the request with ``VIDIOC_S_EXT_CTRLS``
+   and ``V4L2_CTRL_WHICH_REQUEST_VAL``.
+4. Queue the request with ``MEDIA_REQUEST_IOC_QUEUE``.
+5. Wait for the buffers to be dequeued with ``VIDIOC_DQBUF``; the request is
+   completed once all its buffers are done.
+
+The source image format, width, height and stride are not part of the
+controls; they are taken from the format negotiated on the output queue with
+:c:func:`VIDIOC_S_FMT`.
+
+Face detection results
+======================
+
+When the request runs in ``V4L2_MTK_AIE_MODE_FD``, ``result->fd`` is valid.
+``num_faces[level]`` is the number of faces found on pyramid level
+``level``, and the first ``num_faces[level]`` entries of
+``faces[level]`` describe them. The bounding box is in the coordinate
+system of that pyramid level.
+
+Face attribute results
+======================
+
+When the request runs in ``V4L2_MTK_AIE_MODE_ATTR``, ``result->attr`` is
+valid. It holds the raw hardware output of the age, gender, race and
+"is indian" channels.
+
+Facial landmark results
+=======================
+
+When the request runs in ``V4L2_MTK_AIE_MODE_FLD``, ``result->fld`` is
+valid. The driver reports ``V4L2_MTK_AIE_FLD_LANDMARKS`` landmark positions
+for each of the faces passed in ``v4l2_mtk_aie_param.fld_input``, together
+with a blink score and a confidence value.
-- 
2.45.2



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFF1606A33E
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 13:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ccsB817Q;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=CD3sYBA6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kjQlHYyhWdajCgzofBdPoft83/7ftZDkWPwL9ZoRf1g=; b=ccsB817Q6LEN1o5rkQjyh3b/LQ
	buCvwuFoz+F/Zmq/Ruh9JFZpqn0mXA2aOsXqoQc2LQ0BCEbKm6R31opuCplSVL7SjfIMva7We3k0v
	x40UfM9DHSVudUKCu/jL6CZqI7s8lmitWPs7sR7MjaMBdQVt0z6HTSUjvt0JIEwACw+SnkDM7BGov
	8FupAvYyfllijxg9SKgDDx8CBHmBqgGbrr3b/W3raQoTZOsIMzNxVtulF0dKNAzDoomJ4NmgRPMv4
	pcWOOl7cdhLEBNBwR+GyfgL//DPoyBF/YVYlXEdCW6E3pSGRpR4Yv0gB3/kWMqgUmabqkEDevP1Ke
	V+Wuqb7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHKR-0000000C4Y1-4BGB;
	Wed, 09 Dec 2026 13:03:28 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHKP-0000000C4Wt-0QLd;
	Wed, 09 Dec 2026 13:03:26 +0000
X-UUID: e8556612f3d011f1a170bf5142e12a73-20261209
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=kjQlHYyhWdajCgzofBdPoft83/7ftZDkWPwL9ZoRf1g=;
	b=CD3sYBA6WKcqVT5kKyoS3VhnG6UleX9PAalARL9+Ep918QQ80I3CPCEswz/3Ep9fA22hnkNbAJlOmSc/lexhT8tn9t3YhoTAPmKImvZ3eoM3Q/7EQVVtkKCC/1Kjft1TgMvRSXl5B/eBTfdNTKTogEzUZz+Y7kEs6JpkovW0vcA=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:90ae9e8c-f99f-4c63-a05d-6a8204e91cbc,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:a7022f64-7e64-4e67-a26d-1a92a2376b47,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:1,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e8556612f3d011f1a170bf5142e12a73-20261209
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw02.mediatek.com
	(envelope-from <justin.yeh@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 768493846; Wed, 09 Dec 2026 06:03:20 -0700
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 21:03:17 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 9 Dec 2026 21:03:17 +0800
From: Justin Yeh <justin.yeh@mediatek.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: Fish Wu <fish.wu@mediatek.com>, Bo Kong <bo.kong@mediatek.com>,
	<Project_Global_Chrome_Upstream_Group@mediatek.com>,
	<linux-media@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Justin Yeh <justin.yeh@mediatek.com>
Subject: [PATCH v7 0/5] media: platform: mediatek: Add the MT8188 AIE driver
Date: Wed, 9 Dec 2026 21:02:02 +0800
Message-ID: <20261209130227.1089985-1-justin.yeh@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_050325_150423_15324ADD 
X-CRM114-Status: GOOD (  32.80  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a V4L2 memory-to-memory driver for the MediaTek AI Engine (AIE) found
in the MT8188 SoC, together with its device tree binding, the userspace
API and its documentation.

The AIE accelerates face detection, facial landmark detection and face
attribute analysis. The driver exposes it as a single video node with a
raw image output queue and a V4L2_META_FMT_MTFD_RESULT metadata capture
queue, and it is driven through the media request API: the per-frame
parameters travel in request controls, so several frames with different
parameters can be in flight.

The driver is posted one operation mode at a time, so that each can be
reviewed on its own:

  1/5  the device tree binding.
  2/5  face detection, the foundation: buffer management, the hardware
       bring-up, the V4L2 plumbing and the request/control handling.
  3/5  face attribute analysis, which adds a second set of DMA
       descriptors and result buffers.
  4/5  facial landmark detection, which is a separate hardware path with
       its own firmware blobs, register window and DMA buffers.
  5/5  documentation of the driver and of the metadata format.

Userspace
---------

The AIE is already used by the MTK ISP7 IPA of the ChromiumOS libcamera
tree, which sets the two controls by name ("FD detection init" and
"FD detection param"), see:

  src/libcamera/pipeline/mtkisp7/face_detect/aie.cpp
  https://chromium.googlesource.com/chromiumos/third_party/libcamera

The control names and the layout of the init and param structures are
exactly what that implementation passes, so an application written
against it works with this driver unchanged. Only the control base moved
(from 0x10c0 to 0x1fd0), which does not matter because the controls are
looked up by name.

This is also why max_img_width, max_img_height, src_img_fmt,
src_img_width, src_img_height and src_img_stride are still part of the
parameter structures even though the driver could take them from the
output queue format: existing userspace fills them in. The driver uses
them when they are set and falls back to the negotiated format otherwise.

The device tree node uses interrupt 787, which is the value the hardware
uses on MT8188.

Testing
-------

The series was run on an MT8188 Geralt Chromebook, using the firmware
already present on the device:

 - probe, IOMMU attachment and the firmware load (22 MB of blobs) succeed
 - both controls accept the structures userspace passes: 20 bytes for the
   init control and 444 bytes for the parameter control
 - a run driven by plain streaming completes and returns a result buffer,
   and a run queued as a media request, with the output buffer inside the
   request, returns the same result
 - no IOMMU faults are reported
 - feeding a 640x480 image containing a face returns 41 candidate boxes;
   the highest scoring box, (264,180)-(440,404) with score 154, covers the
   face. An image without a face returns no candidates, so the engine is
   not reporting spurious detections.

v4l2-compliance 1.28.1 reports 42 of 46 tests passing. The four failures
come from two causes:

 - VIDIOC_QUERYCAP. The tool treats V4L2_CAP_META_CAPTURE as an input
   capability, so a device with a video output queue and a metadata
   capture queue looks inconsistent to it unless
   V4L2_CAP_VIDEO_M2M_MPLANE is set. Setting that bit makes the tool
   require video capture formats instead, which this device does not
   have, so the capability is left as is.

 - the second-open and unlimited-open tests, and the REQBUFS test that
   then cannot run. The driver keeps a single context by design: the
   hardware has a single instance and can only run one job at a time.

Every commit builds on its own: the driver was compiled as a module with
clang (LLVM=1, W=1) for arm64 against linux-next 20261207, with DEBUG_FS
both on and off, and checkpatch reports no errors or warnings. The
device tree binding passes dt_binding_check and mt8188-evb.dtb builds.

Note on authorship
------------------

The series was posted as v2-v6 by Sarang Chaudhari, who has since moved
to another team. I picked it up, reworked it according to the review
comments, and am posting this version.

Changes since v6:

 - The driver is now split by operation mode, with the UAPI defined once
   in patch 2 because the result structure is a union that covers all
   modes.

 - The payload of V4L2_CID_MTK_AIE_INIT and V4L2_CID_MTK_AIE_PARAM is
   defined in the UAPI header, so that userspace knows what to pass.

 - freq_level is part of the parameter structure: the libcamera IPA fills
   it in.

 - V4L2_META_FMT_MTFD_RESULT and the driver are documented, including the
   request/control sequence. The driver documentation follows the
   structure of dw100.rst.

 - Unused fields are gone (fd_pose_adr, the two reserved fields, the
   aie_static_info wrapper, the attribute parameter queue with w_idx/r_idx,
   and the per-face FLD output array), the face detection and attribute
   start sequences are merged, and the driver no longer copies back to
   userspace data it already knows.

 - The YUV2RGB, RS and FD configuration tables are described by
   structures, so a field is set by name instead of being masked into a
   32-bit word. Fields the driver does not program are kept as unnamed
   members, so the table layout is unchanged.

 - The per-loop loop is kept flat rather than nested by RPN level: the
   body indexes four parallel per-loop arrays by the same index, so
   nesting would still need the flat index and would not simplify it.

 - Fixed a bug where the per-request control values were never applied:
   the driver never called v4l2_ctrl_request_setup().

 - Fixed an out-of-bounds write: fld_face_num was used as a loop bound
   over arrays of FLD_MAX_FRAME entries without any check. It is now
   validated, together with the region of interest, the rotation, the
   padding and the pyramid size.

 - Fixed an out-of-bounds read in the debugfs dump of the attribute
   configuration buffers.

 - Rejected a crop that would make an up-scaled pyramid level a single
   line, which divided by zero in the resizer step calculation.

 - Removed the CONFIG_INTERCONNECT_MTK_EXTENSION DVFS/QoS code; that
   symbol does not exist upstream.

 - Converted the driver to the current kernel APIs: the vb2 wait_prepare
   and wait_finish callbacks no longer exist and v4l2_fh_add()/v4l2_fh_del()
   now take the struct file. v6 does not build on linux-next any more.

Not addressed yet:

 - A few UAPI fields carry values whose meaning still needs the hardware
   owner to confirm (the feature threshold range, the landmark definitions,
   the rip/rop units and the meaning of each attribute channel). They are
   described as far as possible and will be completed with the vendor.


Justin Yeh (5):
  dt-bindings: media: mediatek: Add MT8188 AIE
  media: platform: mediatek: Add MT8188 AIE face detection driver
  media: platform: mediatek: Add MT8188 AIE face attribute support
  media: platform: mediatek: Add MT8188 AIE facial landmark support
  media: docs: Document the MediaTek AIE driver and its metadata format

 .../bindings/media/mediatek,mt8188-aie.yaml   |   85 +
 .../userspace-api/media/drivers/mtk-aie.rst   |   57 +
 .../media/v4l/metafmt-mtk-aie.rst             |   87 +
 MAINTAINERS                                   |   10 +
 arch/arm64/boot/dts/mediatek/mt8188.dtsi      |   13 +
 drivers/media/platform/mediatek/Kconfig       |    1 +
 drivers/media/platform/mediatek/Makefile      |    1 +
 drivers/media/platform/mediatek/aie/Kconfig   |   20 +
 drivers/media/platform/mediatek/aie/Makefile  |    5 +
 drivers/media/platform/mediatek/aie/mtk_aie.h | 1208 ++++++
 .../media/platform/mediatek/aie/mtk_aie_drv.c | 3581 +++++++++++++++++
 .../platform/mediatek/aie/mtk_aie_v4l2.c      | 1634 ++++++++
 drivers/media/v4l2-core/v4l2-ioctl.c          |    1 +
 include/uapi/linux/mtk_aie_v4l2_controls.h    |  312 ++
 include/uapi/linux/videodev2.h                |    1 +
 15 files changed, 7016 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/mediatek,mt8188-aie.yaml
 create mode 100644 Documentation/userspace-api/media/drivers/mtk-aie.rst
 create mode 100644 Documentation/userspace-api/media/v4l/metafmt-mtk-aie.rst
 create mode 100644 drivers/media/platform/mediatek/aie/Kconfig
 create mode 100644 drivers/media/platform/mediatek/aie/Makefile
 create mode 100644 drivers/media/platform/mediatek/aie/mtk_aie.h
 create mode 100644 drivers/media/platform/mediatek/aie/mtk_aie_drv.c
 create mode 100644 drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
 create mode 100644 include/uapi/linux/mtk_aie_v4l2_controls.h


base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
-- 
2.45.2



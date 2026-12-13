Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535E1606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1S4nauR9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkMh0YBj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1R38aJu5VWs7soJPx5/dglHpe9DzxoMw2b0h+SZKFeo=; b=1S4nauR9wgW+0/TMccWZKjiH7N
	eZumGb37kYgfmX4azrwsvHKP5yH3U9Bso2Au1pF5oNtu5OqJyBlmo0ml4msD8n5ackDKlpQTOdf4A
	Bv0j7wxnsSYLO14GVoCGcPG2T7blAwkarcdcksohWoHsOfT5vkD5oKB42Y9qd72QYwtz1jCP4Oy5Y
	LOlSRuDdPBtXYCLn7PAoAlD97FPDEhpWtnjoKxQA8xLYBHtrk+tD1XdFCafV1lnroL9idcOk2y5od
	DXhdIbrJ+kt2RHfzzIG0yuoeaAQIZ16neNTdEKWscoPsuJTOIIwjaTP5PKAaw+wBPcCy+txSINkAR
	7YpMr6lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf7a-00000004KAr-1b5R;
	Sun, 13 Dec 2026 08:39:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf36-00000004Cip-0tK9;
	Sun, 13 Dec 2026 08:35:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DA1D34511F;
	Sun, 13 Dec 2026 08:35:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150915;
	b=QJwrB4kcVJ+0il65k+uHkZB3X99Zw5acDuura3vAvlMr8TOaMkkU9TuobZ02CQwKkjT/
	 d8B/GXTpjtHISM3O4FE7ptSMBCBK/rwkiftm1e42m7YkTJHWWh1cnyOPHQ4jrRJBnvYrT
	 4sbBkKmFd3Rs9Z1+QctZVJNIqMQnK1ebdxxfgEiKldXy6SHTB07royWhXMADVD9g2u2Ep
	 fTS/68NCj2nZ0L2KQ+RZZE3Ntuh5RM6OrqQwaab9UrCnFW7zkBVx05R4tvBGE3wNfqvcY
	 K+4qygvvCDf+HJy242xhvhyn2sQ8qQH573h4s3ttHbF2tfl1ujsbxP616CfLBDlOvmg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150915;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1R38aJu5VWs7soJPx5/dglHpe9DzxoMw2b0h+SZKFeo=;
	b=wU/pf10/dILCHpt5c4vBR07qXhPDp1tcVBPzHUw2RYZltqVMMUB8WMW/6XhgZx1a1+Uf
	 q7unT0RWXDNTyGaH6UBW+90/NTffRcAXXxgWl8fYjOMzUfAc3tCgvv+EuoahXQMV+VjYp
	 u3mLnqgMFJE8qpY64PFf1RjSxSP70nyApDquv6ZeLLaL3UAuudKk88M3Jl/Baro4G4q5j
	 lm5md3dWfmajZsdXKK0exrNBmzi0VPu8RzeBpkx8a+hdM/AJaa6ZJnMg1n+Q4rJXmrsVc
	 QQxF9DN5wdfUh+FxRKzituLBWWXRbwP+XqvAJois2FlQDkb1iDHd2uyywmn66+EQ9uA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 69AEF1F01570;
	Sun, 13 Dec 2026 08:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150915;
	bh=1R38aJu5VWs7soJPx5/dglHpe9DzxoMw2b0h+SZKFeo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hkMh0YBjaJAqnIhg+X6knUZZ80Z346N94e7BX1cxs5ZghMvu3RTAxo9FM9gFp0/T2
	 bPXBdomz4/sFWNblHhJfJQPQ787kTOlGPR8CCOnxRUyjnH4kx0k1WQTJEaFC/ciA+k
	 MRHydM3Fy9TdLk2xENqtg1KycsBBRz2gWuYXXlKiE+r5bPfAHcaoIE/wil3MY3ftIs
	 XFFBMb995WYxMokgn7n5G4NYxnRzcSrmb4nxqlP7JClsX6qoYEyeMl64RYDNI141H3
	 hVdNouceh543wx6u0O1s6yeXSk9Yb3OOF49UTE/1aTpVeUDEz/43X2i1b94XghDF4y
	 Q22wSikq/f9GA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB954533EF;
	Sun, 13 Dec 2026 08:35:07 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:05:06 +0530
Subject: [PATCH 1/7] media: v4l2: Add the MediaTek MT21S tiled NV12 format
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-vcp-v1-1-29d691be3039@yahoo.com>
References: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
In-Reply-To: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sumit Semwal <sumits@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Tiffany Lin <tiffany.lin@mediatek.com>, 
 Andrew-CT Chen <andrew-ct.chen@mediatek.com>, 
 Yunfei Dong <yunfei.dong@mediatek.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linaro-mm-sig@lists.linaro.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150905; l=3333;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=2dQ7SJU3W8XllBMWt196lwlj4rOa0+zbpkE61bsaaZY=;
 b=1wI8gSypynDZ+eF9QGyn+SvU9CND47v7rSWHzmWstVCwKgCGodgFc/FAjijMWziHrtW9czWG/
 LfJiI1JyGexC6nssmiyt6dq+AyM0lJHqsYH6+YInDet4elQ1XUCzhVp
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The video decoder of the MT6983 writes the tiles of V4L2_PIX_FMT_MM21
in a single memory plane, with the chroma tiles after the luma ones.
Add a format for it.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/userspace-api/media/v4l/pixfmt-yuv-planar.rst | 5 +++++
 drivers/media/v4l2-core/v4l2-ioctl.c                        | 1 +
 include/uapi/linux/videodev2.h                              | 1 +
 3 files changed, 7 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/pixfmt-yuv-planar.rst b/Documentation/userspace-api/media/v4l/pixfmt-yuv-planar.rst
index 0631919bd667..5a38f4683ac8 100644
--- a/Documentation/userspace-api/media/v4l/pixfmt-yuv-planar.rst
+++ b/Documentation/userspace-api/media/v4l/pixfmt-yuv-planar.rst
@@ -376,6 +376,7 @@ with no padding between each component. A group of 4 components are stored over
 .. _V4L2-PIX-FMT-NV12M-8L128:
 .. _V4L2-PIX-FMT-NV12-8L128:
 .. _V4L2-PIX-FMT-MM21:
+.. _V4L2-PIX-FMT-MT21S:
 
 Tiled NV12
 ----------
@@ -445,6 +446,10 @@ image height must be aligned to a multiple of 32. The number of luma and chroma
 tiles are identical, even though the tile size differ. The image is formed of
 two non-contiguous planes.
 
+``V4L2_PIX_FMT_MT21S`` stores the same tiles as ``V4L2_PIX_FMT_MM21`` in
+one memory plane. The chroma tiles start at ``bytesperline * height``,
+where ``height`` is the aligned capture height from the format ioctl.
+The compose rectangle gives the visible portion of the frame.
 
 .. _V4L2-PIX-FMT-NV15-4L4:
 .. _V4L2-PIX-FMT-NV12M-10BE-8L128:
diff --git a/drivers/media/v4l2-core/v4l2-ioctl.c b/drivers/media/v4l2-core/v4l2-ioctl.c
index b7d248ab7db2..6f86572020e3 100644
--- a/drivers/media/v4l2-core/v4l2-ioctl.c
+++ b/drivers/media/v4l2-core/v4l2-ioctl.c
@@ -1444,6 +1444,7 @@ static void v4l_fill_fmtdesc(struct v4l2_fmtdesc *fmt)
 	case V4L2_PIX_FMT_CIT_YYVYUY:	descr = "GSPCA CIT YYVYUY"; break;
 	case V4L2_PIX_FMT_KONICA420:	descr = "GSPCA KONICA420"; break;
 	case V4L2_PIX_FMT_MM21:		descr = "Mediatek 8-bit Block Format"; break;
+	case V4L2_PIX_FMT_MT21S:	descr = "MediaTek Tiled NV12"; break;
 	case V4L2_PIX_FMT_HSV24:	descr = "24-bit HSV 8-8-8"; break;
 	case V4L2_PIX_FMT_HSV32:	descr = "32-bit XHSV 8-8-8-8"; break;
 	case V4L2_SDR_FMT_CU8:		descr = "Complex U8"; break;
diff --git a/include/uapi/linux/videodev2.h b/include/uapi/linux/videodev2.h
index 5373dba640fa..e974d08b00d9 100644
--- a/include/uapi/linux/videodev2.h
+++ b/include/uapi/linux/videodev2.h
@@ -813,6 +813,7 @@ struct v4l2_pix_format {
 #define V4L2_PIX_FMT_Z16      v4l2_fourcc('Z', '1', '6', ' ') /* Depth data 16-bit */
 #define V4L2_PIX_FMT_MT21C    v4l2_fourcc('M', 'T', '2', '1') /* Mediatek compressed block mode  */
 #define V4L2_PIX_FMT_MM21     v4l2_fourcc('M', 'M', '2', '1') /* Mediatek 8-bit block mode, two non-contiguous planes */
+#define V4L2_PIX_FMT_MT21S    v4l2_fourcc('M', '2', '1', 'S') /* MM21, one plane */
 #define V4L2_PIX_FMT_MT2110T  v4l2_fourcc('M', 'T', '2', 'T') /* Mediatek 10-bit block tile mode */
 #define V4L2_PIX_FMT_MT2110R  v4l2_fourcc('M', 'T', '2', 'R') /* Mediatek 10-bit block raster mode */
 #define V4L2_PIX_FMT_INZI     v4l2_fourcc('I', 'N', 'Z', 'I') /* Intel Planar Greyscale 10-bit and Depth 16-bit */

-- 
2.56.1




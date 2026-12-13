Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6495606A6A5
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3D4GkATB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwWHkRu2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xcWX0F6hesfsDZ4PUs8xHG4G3ZFdy4doFelnYznGWyw=; b=3D4GkATBI6+y1l3I4pnwQhxWRV
	nxG/zn3j/NBOtsHggyV3za2gIqY2RXaSyPjSs8gvX2WM/YZT2algARxSz9Gk7bddnoI/piGx7o8+3
	qiZNajUQpMe14Yo8DVyKYUmyQGlCcToSmIHBmFO9jnaT3/Fy4tFiuPJlSI+c7oQMgf4dITxq6Rur2
	C9KcJ5hmkwZ287qLAiSn0v7NGtJtbsIVjhFdwX6FjNBMIDX2+dJmIS6pINgtPEsNq5FPLnyN8wEcg
	fwoe3DMNJv5O71k1jKLZuh6UH2iIGpXkadF3Ze7Q0L7F4x8PJpjj15jfj+VwTZP1y5uIdyNM2TPeg
	g5unPO7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1L-000000049pN-0Asy;
	Sun, 13 Dec 2026 08:33:27 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf19-000000049Rj-360x;
	Sun, 13 Dec 2026 08:33:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7D91E44FD4;
	Sun, 13 Dec 2026 08:33:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150795;
	b=TLCMMk2epU6US4Qa4kcfgpESoXb+bI9AnNXJKp09Zl4JsXSSiFehKG6dmHy1OSDt8AgT
	 yhJNLrOGAOyqxoJcOV9NpVZrRIrpG+menApIbLnLj9Fi01xzTnVAwZOXrxEsgXM1HRxxk
	 66LvkCWZuqXEEcoYToZNGHaA7yvzoy6XhptSu6QQIhVx5yHV0dC92psWIiI6FLDpGbbRG
	 yDMpxqC5pqFPF6P4cX+sYD4eKpOfteXrzYtHGPEeJbRQPS9LWu94uaSg+XZRIz0qz8282
	 d9n3Qan23LPeAGS65ErhSsTgEJC8kfhqhwWQAHP4MgXNYLP3p6SrZ+7k8JwIdmWXtmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150795;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xcWX0F6hesfsDZ4PUs8xHG4G3ZFdy4doFelnYznGWyw=;
	b=d3FwiKIOreaEga0EtyQhEymIEwQg5dTb1KKyBqzVyvi4lwblDBL1Pu2SSiZuFelIIy4d
	 x+U7UDhYpwGd2cB0jBWQnyPcFdAnGKSdid0wWDX/8+XRSn0dFQPzDmqT/0ZAvN0kaCfIe
	 yaE9n9vZJX/mj696BaUkCxr9CZnbcU+YaCe6kObWMfTGB8ahlUeopUEVxmSEm++9Doey9
	 SMQukhfh1CA+r3C1nWcZIA5IQp7Bwsku1Nrwygi+yemq897x1hHF/mtKNMikjCu40S75v
	 Hu7NQRO7l2U/5MgPJZaZrWL3W25Nbb0j2Sy57SXlchpPKiG4y8jrmdY5mm+tp4HpJBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C54A1F0157D;
	Sun, 13 Dec 2026 08:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150795;
	bh=xcWX0F6hesfsDZ4PUs8xHG4G3ZFdy4doFelnYznGWyw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hwWHkRu2XClJngXuH614qnBOzSSjRX6o1iJfdk1p3cDBlUbkZsaODZsiUPeQc0tZF
	 shVrDN3CvMyIzPKseR2e6CDjGyZNOcFRJ3FFvgkY0BSU5TWxyliwzlMeC7ZFBw8gCP
	 ESjDEB9UmYeGcd4+2lXmCM8O8zG4rDRRXAdQlyyFmA5aLLfhk9Qnh/y6a4Zz9tNhGs
	 iJOe7Sd7v15rj3I8dQRUgCR7pPB7GVbCyuMgmKNIJpwvMqEwIzWPSj1OCv53y++flv
	 lmzGBnonptm1AmSENchRYFtjVBGbckl/P6RDHVWJ84N9dlZeEe3nKNqd35yvmujG85
	 SkaDNcfH4kRxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9ADAE532A7;
	Sun, 13 Dec 2026 08:33:10 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:10 +0530
Subject: [PATCH 1/2] media: mediatek: vcodec: Fix the default encoder frame
 rate
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-vcodec-fixes-v1-1-912e71c0e397@yahoo.com>
References: <20261213-aries-vcodec-fixes-v1-0-912e71c0e397@yahoo.com>
In-Reply-To: <20261213-aries-vcodec-fixes-v1-0-912e71c0e397@yahoo.com>
To: Tiffany Lin <tiffany.lin@mediatek.com>, 
 Andrew-CT Chen <andrew-ct.chen@mediatek.com>, 
 Yunfei Dong <yunfei.dong@mediatek.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Alexandre Courbot <acourbot@chromium.org>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150789; l=1324;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=TlM9Wos7pLdbX2on898HgpMhKgPGKK2TF7Zdbsjm1G0=;
 b=4XLyiZ4DIShpqkwPvsyAKSSW0cT6ObE9eyv0yTDYkiWava50TE/sWUC7OL1RjpjAzKUuLZJ6i
 7zlZvp68wqFAoOzr/3+6HjCAZC50wRJ0EqVpflVZj82HO7sHVqYojmF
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

The default frame rate is set from the default time per frame without
inverting it: the encoder starts at 1001/30000 frames per second
instead of 30000/1001, until userspace sets a frame rate.

Fixes: 7ee20328e470 ("media: mtk-vcodec: venc: set default time per frame")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc.c b/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc.c
index 0d4e94463685..f7e3fbe875d5 100644
--- a/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc.c
+++ b/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc.c
@@ -1294,8 +1294,8 @@ void mtk_vcodec_enc_set_default_params(struct mtk_vcodec_enc_ctx *ctx)
 		DFT_CFG_WIDTH * DFT_CFG_HEIGHT;
 	ctx->q_data[MTK_Q_DATA_DST].bytesperline[0] = 0;
 
-	ctx->enc_params.framerate_num = MTK_DEFAULT_FRAMERATE_NUM;
-	ctx->enc_params.framerate_denom = MTK_DEFAULT_FRAMERATE_DENOM;
+	ctx->enc_params.framerate_num = MTK_DEFAULT_FRAMERATE_DENOM;
+	ctx->enc_params.framerate_denom = MTK_DEFAULT_FRAMERATE_NUM;
 }
 
 int mtk_vcodec_enc_ctrls_setup(struct mtk_vcodec_enc_ctx *ctx)

-- 
2.56.1




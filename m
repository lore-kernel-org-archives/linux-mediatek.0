Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761FC606A329
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 06:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OQUqeIGx;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lVeE65h9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BezpjV/OTSHQc53xa4uJd/qwe8qu59KhikglS+lZbnA=; b=OQUqeIGxgDS7BBoWVkHz9MBKFT
	zEEOQXYKf32n1s3AnOun60KtAJXTI2sUpGjvxuizYrbxg0qzLPEQDbtvRpHq/UT/Age5R0zGNG+bR
	BLMNnbSfv38uD/2ZvqZZeHK3eZAh0wSQfLY5H6/q+UboXTZr0ggeZTf+YTkPKkJxa/JEpBYQ1gnRn
	OzPh+nHdHUGDHz/ZUHeNQZlZHtO+N7qKyuTRrEh2hBMu8falyvCPPinM4Pf11asY8Qsm12N68Vzd2
	JK8cXsiFJARhpbRCcKmUnJC8w6R8NT84AtrI8EJAXC+I39M353ihlIxJZEnwrgItRxjLZGwlzSfL7
	oYdb+iDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xccea-00000004050-023l;
	Sun, 13 Dec 2026 06:01:48 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcceW-0000000404a-2u2M;
	Sun, 13 Dec 2026 06:01:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Be
	zpjV/OTSHQc53xa4uJd/qwe8qu59KhikglS+lZbnA=; b=lVeE65h9L3FdamYFbu
	i2/QnySzC7I3ZTVwvonlIyNihJnDPfKPlJ/G+xMylnmf+hZg7e0Q+aCZjtahP7X8
	/OrMDxkWQjUT14APsAkiiZNPacSIAiHkAxDj/vjAwVu5o2c4QEh/kZ9cIRkPE1JU
	ALb+HGx3zwG6sMHz0rPp8LWjU=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgAXhHiqNB5rt7ZRKQ--.41746S2;
	Sun, 13 Dec 2026 14:01:15 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: tiffany.lin@mediatek.com,
	andrew-ct.chen@mediatek.com,
	yunfei.dong@mediatek.com,
	mchehab@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] media: mediatek: vcodec: Fix VP8 working buffer leak on init failure
Date: Sun, 13 Dec 2026 14:01:12 +0800
Message-Id: <20261213060112.946974-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PCgvCgAXhHiqNB5rt7ZRKQ--.41746S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrurWxKFW5Zw1fXr1rAF1xuFg_yoW8JF1Dpr
	s8KrW7uFWjyFsFvr48Jw48Cay5C3ySgFW8Ww1j9343AryYqF4xXryvya45CrZ7AFsa9a45
	Zr1q9w17XrWavF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U88nwUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7QuZOWseNKvI0wAA33
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_220145_728508_DDFBEAD6 
X-CRM114-Status: UNSURE (   7.02  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vdec_vp8_slice_alloc_working_buf() allocates four working buffers.
If a later allocation fails, vdec_vp8_slice_init() frees the instance
without freeing the buffers already allocated.

Call vdec_vp8_slice_free_working_buf() on the error path as done in
vdec_vp8_slice_deinit().

Found it by a self-developed static analysis tool and compile-test passed.

Fixes: 7a7ae26fd458 ("media: mediatek: vcodec: support stateless VP8 decoding")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 .../platform/mediatek/vcodec/decoder/vdec/vdec_vp8_req_if.c      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp8_req_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp8_req_if.c
index 391e789a5a13..6d9b92a470f9 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp8_req_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp8_req_if.c
@@ -309,6 +309,7 @@ static int vdec_vp8_slice_init(struct mtk_vcodec_dec_ctx *ctx)
 
 error_deinit:
 	vpu_dec_deinit(&inst->vpu);
+	vdec_vp8_slice_free_working_buf(inst);
 error_free_inst:
 	kfree(inst);
 	return err;
-- 
2.25.1



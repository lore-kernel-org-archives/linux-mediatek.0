Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91535606A323
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 05:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GmpLXb07;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VkSJHwYu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:
	From:Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VqWAXQXsiLNg5jwi9B7jFb+dRB0BSqG3ijsAt4ypWxk=; b=GmpLXb07y7mLbMe6NnByUwX2jg
	t55EqRSKujXqR6xD59fwTC3+UADFFPbLqikWDpNhqoGwhyrquPnH8JnYNFdBSPKvDPH3iWL0WHy1H
	lOK2JFJTJQU4tCIkYs1MtS3dE7fd5cALfYg10DQJmSyIjSPO63mHiLSPMiyp56nzBYVE75GPkR8xv
	6ciKDxsThXyKzeF8vxYk5YJbvIFkoHNnHKN6CbOFJQ4fY740ZOtxL06RDaosr85/eeQIA/ToyV47I
	4fipoB7Ewg5gbGbBmHBbROxGFlPfVnoEnkcgJ/p3W5XUTPoRbFL99PRjV5KyCrPxaHRXp/g8Yr1wY
	7W4DT6tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbX1Z-0000000Dv4O-1M7e;
	Thu, 10 Dec 2026 05:49:01 +0000
Received: from mail-ot1-x348.google.com ([2607:f8b0:4864:20::348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbX1W-0000000Dv1X-2YWH
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 05:48:59 +0000
Received: by mail-ot1-x348.google.com with SMTP id 46e09a7af769-851f720d7afso1107140a34.3
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 21:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796881737; x=1797486537; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VqWAXQXsiLNg5jwi9B7jFb+dRB0BSqG3ijsAt4ypWxk=;
        b=VkSJHwYu/uLuE+FvBwz47hPT9jEjCx4dCSKNFUUgzaX7UhpxIlxH5tEBIq56McgE4I
         TMZIpVwZXX8GN+ldoDH8FMfFNXVA2+SPUDx0omgJzxAxvTXPw0gebuqqoPdSad7iIebW
         IbjvdBsMksvfpXLP+2aun4oAxLs0Po4I0/Pj9H0r0qT7EKqtn7we4NaVaKxvJGJf8ltu
         BeZL9++tac6xol3chPcTUbwUZbHowBME0Qv9rMHwup8T/nvABzKvNa8HIU+8WaaQJHFK
         Km758FxAjxRKyp0vpNzdskA8yfZpKMFTVlxp9YMCZg7K83/HGGdZE+dXEfVbkCsJlF+f
         FLKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881737; x=1797486537;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VqWAXQXsiLNg5jwi9B7jFb+dRB0BSqG3ijsAt4ypWxk=;
        b=o3cJ3IxouDgMlr0AfOEjx1fwuaa5SMIU7hRbZyMfj6hlJYNtycRDd0/Rd6yJ4Zow/6
         bqUmRoQnjDotI/Bct3/vY5K7eDgVpKhS6ZSZjv7zUKkrVI25HKmhdpiLN4XQBHbxHdUq
         bmYG9yChZTtJzbvMXPSFZxI7rOAsq+AJFdS5zLMOt/JsSAVxvfEn1G6NdRf94bjZfolj
         K5VzO7OQ+d3ZZB+tR74IPdZMvWrFrY+SaCW5TUg+M4/ajl/sZhroJz7xPiedNsF1x1wj
         nqgWeuxVHAWefJeLXObHuvrAy/sSi2n4mth45JZJsNQhqqYvIkShE1efhc2QL+Qn61S8
         B5AQ==
X-Forwarded-Encrypted: i=1; AL+hErGKqJ4ub/fhZeI7zuKRGabYWQAbX57RdCNJcxAq5D6GI0hA2UJ3STY76hPb2UWPowOgKHchiHhnhdvQ9k64Tw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9YTDiirS9pzmHlgL7BOkPHBIXkliZhdtvZMs8WxZVraM3dKb9V
	wHQsA5jQ20aRiO36AMxOxhGGVjIthVtyCpDUW/mj7+0TW2QjOKrAcbO0vGlYGwRr7vB4hO6JZep
	z8rVHvnuoCA==
X-Received: from oiya19-n1.prod.google.com ([2002:a05:6809:2013:10b0:56d:b7b4:fabf])
 (user=yidilin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c3ea:b0:4cb:ae51:5971
 with SMTP id 5614622812f47-57f93edf345mr4734357b6e.32.1796881736786; Wed, 09
 Dec 2026 21:48:56 -0800 (PST)
Date: Thu, 10 Dec 2026 13:48:44 +0800
In-Reply-To: <20261112061736.4014993-1-yidilin@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261112061736.4014993-1-yidilin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210054845.1646409-2-yidilin@google.com>
Subject: [PATCH v2 1/2] drm/mediatek: dp: Handle I2C-over-AUX NACK replies
From: Yidi Lin <yidilin@google.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_214858_670653_EB4CF077 
X-CRM114-Status: GOOD (  14.19  )
X-Spam-Score: -9.5 (---------)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Cc: Simona Vetter <simona@ffwll.ch>, Yidi Lin <yidilin@google.com>, linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, Matthias Brugger <matthias.bgg@gmail.com>, linux-mediatek@lists.infradead.org, CK Hu <ck.hu@mediatek.com>, David Airlie <airlied@gmail.com>, linux-arm-kernel@lists.infradead.org, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_dp_aux_wait_for_completion() only takes AUX_RX_AUX_RECV_COMPLETE as
the sign that the reply has been received. For an I2C-over-AUX reply
with I2C_NACK, the controller raises AUX_RX_EDID_RECV_COMPLETE but not
AUX_RX_AUX_RECV_COMPLETE, and the 400 us timeout status is not raised
either. The driver then waits until its retry loop runs out and returns
-ETIMEDOUT, so the NACK is reported as a timeout several milliseconds
later, e.g. when an I2C address without a device behind the sink is
accessed through the DP AUX DDC adapter. I2C_DEFER replies raise the
same status as I2C_NACK.

Which receive-complete status is raised depends on the reply code.
AUX_NACK and AUX_DEFER replies only raise AUX_RX_AUX_RECV_COMPLETE.
I2C_NACK and I2C_DEFER replies raise AUX_RX_EDID_RECV_COMPLETE but not
AUX_RX_AUX_RECV_COMPLETE. ACK replies raise both, and also
AUX_RX_MCCS_RECV_COMPLETE. Accept any of the three. In our tests the
MCCS status was always raised together with the EDID one, including for
transactions to the MCCS I2C address, but it is accepted as well in case
a reply only raises it.

Fixes: f70ac097a2cf ("drm/mediatek: Add MT8195 Embedded DisplayPort driver")
Signed-off-by: Yidi Lin <yidilin@google.com>
---
New in v2.

 drivers/gpu/drm/mediatek/mtk_dp.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_dp.c b/drivers/gpu/drm/mediatek/mtk_dp.c
index f656b85b84212..bb1c323a6ad3c 100644
--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -46,6 +46,9 @@
 #define MTK_DP_HDE 2
 #define MTK_DP_PIX_PER_ADDR 2
 #define MTK_DP_AUX_WAIT_REPLY_COUNT 20
+#define MTK_DP_AUX_RECV_DONE (AUX_RX_AUX_RECV_COMPLETE_IRQ_AUX_TX_P0 | \
+			      AUX_RX_EDID_RECV_COMPLETE_IRQ_AUX_TX_P0 | \
+			      AUX_RX_MCCS_RECV_COMPLETE_IRQ_AUX_TX_P0)
 #define MTK_DP_TBC_BUF_READ_START_ADDR 0x8
 #define MTK_DP_TRAIN_VOLTAGE_LEVEL_RETRY 5
 #define MTK_DP_TRAIN_DOWNSCALE_RETRY 10
@@ -882,7 +885,13 @@ static int mtk_dp_aux_wait_for_completion(struct mtk_dp *mtk_dp, bool is_read)
 		}
 
 		aux_irq_status = mtk_dp_read(mtk_dp, MTK_DP_AUX_P0_3640);
-		if (aux_irq_status & AUX_RX_AUX_RECV_COMPLETE_IRQ_AUX_TX_P0)
+		/*
+		 * Which receive-complete status is raised depends on the reply code:
+		 * AUX_NACK and AUX_DEFER replies only raise the AUX one, I2C_NACK and
+		 * I2C_DEFER replies do not raise it, and ACK replies raise all of them.
+		 * Accept any of them.
+		 */
+		if (aux_irq_status & MTK_DP_AUX_RECV_DONE)
 			return 0;
 
 		if (aux_irq_status & AUX_400US_TIMEOUT_IRQ_AUX_TX_P0)
-- 
2.56.1.987.g2ec0ab4260-goog



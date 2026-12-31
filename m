Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EA660A2637
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 00:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P04Els0+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMzfbg+B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=; b=P04Els0+N+s4eB
	A99n78IVdYEuDvFHUvhWcJNbVDe3GNhBb7mO757NyyVPjswklJ+Nq4uwXzcL0G+vBB/xglQtGHpc7
	8XyNf6UTQVF2OxTa9s5tTyJ4JsR8r8AmlYzu1FlphplcDKXebZrbvNuLyZHG0ibxK7r91MQoxWB4x
	r43/GsRcu3WE+wxO7AnXdMIG1xA726M00ugGn+Eh5laKULMa/y0FccW1P9GFN/RW6ZbRzbRBCMd7A
	MhULPdpqavBKSnPSvmXtrIjxTgVTNRnzqKdhdCQ4nukt8GbjwKTGpXYbMdp9IV+l18XgCRv80mtnC
	wV46KtOGREvpnazpm5iA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4Qw-00000006iCA-1LPW;
	Thu, 31 Dec 2026 00:54:22 +0000
Received: from mail-oi1-x233.google.com ([2607:f8b0:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4Qp-00000006i5f-2vfd
	for linux-mediatek@lists.infradead.org;
	Thu, 31 Dec 2026 00:54:16 +0000
Received: by mail-oi1-x233.google.com with SMTP id 5614622812f47-59909719be3so182738b6e.2
        for <linux-mediatek@lists.infradead.org>; Wed, 30 Dec 2026 16:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678454; x=1799283254; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=;
        b=VMzfbg+BVnQkbvD+4vh0uSqzobNI7rEUw4h+bOhLzOHKZ/FozILIIJ8Nb0WLNYhmGM
         K2LrvbNZAMQqior3mgWdvjdvZGV7+5oJZR2E7imFg9TkOSziv2CbiKIixB4T0AJ5toGd
         NfcAMjPmx14CaG0LRHiGpJaPvvGCSlRy0clkoPMwZtUrp9IEhwe6aIsB12tHJYUxJ2WU
         3/latUsbGm5eM9hgJrrWUaAgXZUZV3wQF1S8hAmONr3GTslLY9CnD/C+jqc6wbKPB+S3
         c+y09iOyBhEajOJDqZmFwgDqyCygaQNpl+16XUa49TGsyJAI/60BcAToieCBGZ6br2SK
         hLLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678454; x=1799283254;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=;
        b=KWwyjoRiIIasnMMthbQVSUoYd+VTemWxQTOTKea7btZYww8S5C17LAxQiEW2/CLbO4
         TRCo2k7nyH/xyhyYuZrDRBK4Tf9SsHy5t5/hQGavXLtk5lJkPh7qDRz2o6GFm1B73iTP
         AdOBATLTeNgJjt1eqSz/C7Dmx0QDXn13DEoL/kRa2hQiZunVwrWMZIGClhnlIi/B1OfA
         pm9Izw4R+7L34eEb8ijxm2Xvsq8qie+e0AtLlCaeRm/xYuZdvVFU/QPnH2ZhBi2QNXgm
         KtTw7CTAAVFCb/4ze6F6PEUZZbN8uSBsMMPTjKT/mp0OdYOvP7zBfiQnHXHUgyOZhVlv
         6+6g==
X-Forwarded-Encrypted: i=1; AL+hErG0KBFAAYqe4SYMqPabKzN2mLYuGEMIfVBwjwcvRvtOfu31B1RRkJkvgISau9/XI838djQKIWTpxlonOa3izg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHB63q4iB3mwI1TX0Oc0EcLx+feMNFsrhYWCkppGCIMK9k5RRSZ
	0xorPzSLlVNJX4JCCD/M46Ku/MG77TbaOkFs5A4rGlL2tSpCKZq/02Pl
X-Gm-Gg: AZFdTZdeuijCOhIEtAWYHuCrBFj9b3ii605xnXdQX5Jo+PmIBQA3aPoeytBm3YLcKIo
	Bao4vVcie2m2sPd/QoUWovuJmowBLNYXhlbzLUGmcl4JKHvhx6jmeONIHgOlOJ/4SENgpEYYe62
	L5kN0DJ1niBP9ejRI3EOeo8kfxSBNOJJMlVp4zsWRNvc2swqMWaEbLvnuWg5rf2efQ7lnyH6zpd
	cdKRTGZtEc2Vx437RgNv72LRj+kWK/dCvnlx3EjS3cZeEiMG7HRPPfkvcuXCcO2X5HBjxD2DOjb
	r3sE8LWgzf27GB9qbMdxT96yESxioQXUdaahYKGVY4Xj+/sxoqRtLqgCnMQN2bZEDfSz4E8n4Ie
	KQoN6Z5P/KNSCo8jK2vgSfw7YioADEGPuZ76zJvWSAVs0UkBe7z9szDF5D/yvPJULQmj3pSDIyN
	xueT7zSzZNslDd3jlY0xpskM8tTUq5cEdqMnPvaSZ4FPhG5dn1z3d2tjXuQ2Sj5KA68CHsjGvxU
	GyzRHjGlZQEoUJqV06TD4CgAxRvyE3imFSjoM3aTPVKwQel2jpJLfjXF7aYSsohlVdEJ3amwbOM
	aLiRfOzrap7gD0rP8kAdzQt9byRaJnRcUj1NKQK/vuWd32mnLImV1j27iF40LznDn0peNzGA+QU
	0fMczlp7C44/P4ZHnHgpw1mySTobayKvnqeuCQhmEjhbWfpi8UVoHpjW5XLQw6zpF584x2MaeYL
	wMaRC9ZJ/uYypYhN/DKXEo3Av5CgFUkWhDl6VOcILlWmmo0axTc0zVcvSRIrymLIpOgveEeKU4n
	G8=
X-Received: by 2002:a05:6808:191c:b0:4dc:1374:99ae with SMTP id 5614622812f47-589a4f94570mr22889674b6e.56.1798678454582;
        Wed, 30 Dec 2026 16:54:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:37 -0700
Subject: [PATCH v7 10/25] clk: mediatek: Restore the bypassed mux parent
 only for its clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-10-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_165415_746723_B0745A97 
X-CRM114-Status: GOOD (  14.94  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a peer vetoes a clock change before the mux notifier runs, the
abort handler can select parent zero or a parent saved for an earlier
change. A nested change can also overwrite the saved parent while the
mux is on its temporary bypass clock.

Reserve the saved parent for the change that selected bypass, after
checking that the current parent can be restored. Release that
reservation if selecting bypass fails, so a later change can still
prepare. Ignore completions that do not own the reservation. Report
a failed restore without stopping the remaining completion callbacks.

Fixes: b66add7a74e8 ("clk: mediatek: mux: add clk notifier functions")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
---
 drivers/clk/mediatek/clk-mux.c | 25 +++++++++++++++++++------
 drivers/clk/mediatek/clk-mux.h |  2 ++
 2 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..594863adb945 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -414,20 +414,33 @@ static int mtk_clk_mux_notifier_cb(struct notifier_block *nb,
 	struct clk_notifier_data *data = _data;
 	struct clk_hw *hw = __clk_get_hw(data->clk);
 	struct mtk_mux_nb *mux_nb = to_mtk_mux_nb(nb);
-	int ret = 0;
+	u8 index;
+	int ret;
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
-		mux_nb->original_index = mux_nb->ops->get_parent(hw);
+		index = mux_nb->ops->get_parent(hw);
+		if (index >= clk_hw_get_num_parents(hw) ||
+		    !clk_notifier_prepare(&mux_nb->guard, data))
+			return NOTIFY_BAD;
+		mux_nb->original_index = index;
 		ret = mux_nb->ops->set_parent(hw, mux_nb->bypass_index);
-		break;
+		if (ret)
+			clk_notifier_complete(&mux_nb->guard, data);
+		return notifier_from_errno(ret);
 	case POST_RATE_CHANGE:
 	case ABORT_RATE_CHANGE:
+		if (!clk_notifier_complete(&mux_nb->guard, data))
+			return NOTIFY_DONE;
+
 		ret = mux_nb->ops->set_parent(hw, mux_nb->original_index);
-		break;
+		if (ret)
+			pr_err_ratelimited("%s: failed to restore clock parent: %d\n",
+					   clk_hw_get_name(hw), ret);
+		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
 	}
-
-	return notifier_from_errno(ret);
 }
 
 int devm_mtk_clk_mux_notifier_register(struct device *dev, struct clk *clk,
diff --git a/drivers/clk/mediatek/clk-mux.h b/drivers/clk/mediatek/clk-mux.h
index 1a9baf306b4a..e50f0c2e7c8d 100644
--- a/drivers/clk/mediatek/clk-mux.h
+++ b/drivers/clk/mediatek/clk-mux.h
@@ -7,6 +7,7 @@
 #ifndef __DRV_CLK_MTK_MUX_H
 #define __DRV_CLK_MTK_MUX_H
 
+#include <linux/clk.h>
 #include <linux/notifier.h>
 #include <linux/spinlock.h>
 #include <linux/types.h>
@@ -221,6 +222,7 @@ void mtk_clk_unregister_muxes(const struct mtk_mux *muxes, int num,
 
 struct mtk_mux_nb {
 	struct notifier_block	nb;
+	struct clk_notifier_guard guard;
 	const struct clk_ops	*ops;
 
 	u8	bypass_index;	/* Which parent to temporarily use */

-- 
2.53.0



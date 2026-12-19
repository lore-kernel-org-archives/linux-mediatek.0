Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45ACC606A6BD
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 22:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aTbJE5rD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V14HsOzy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6CXxydvQF3tSm+3SZdZlBwjlr68nTMxq2h/jhRw40gU=; b=aTbJE5rDUQB3K/
	wCXCUVSCCPljf4VNeaRUbjAxpRS03E6rtHggkgjIeuEfNWt6bXPimxR46GdymgNeRJUDNFO1EAe5v
	zJuhhtiRXAtQJ0hY2Zi7dWIaIOH2LhGm0Bj7pa2+zr2vHXn86y1HVtJssYvLh9rENFmZv6n56x5Fb
	kZOMvaw0wW7kLaLkR/CpkfotAt5vz2pWRbA0N2XlTM6WJY1iQDwN/n1yKnA1ohAKa6fZBtACA+/dF
	oHJd0vmxpnqNjz2UKvmqnvrv9Ic9cteFwI7DFnrBO4GZen+qsbGJZb+OnMEx7DaVWKihu/dD629kQ
	a7hN7Sr4tHGSSM62/dBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf37p-00000005OFy-3tmk;
	Sat, 19 Dec 2026 22:42:01 +0000
Received: from mail-oa1-x2a.google.com ([2001:4860:4864:20::2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf37m-00000005OCX-42HO
	for linux-mediatek@lists.infradead.org;
	Sat, 19 Dec 2026 22:42:00 +0000
Received: by mail-oa1-x2a.google.com with SMTP id 586e51a60fabf-510e2404096so835061fac.2
        for <linux-mediatek@lists.infradead.org>; Sat, 19 Dec 2026 14:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720118; x=1798324918; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6CXxydvQF3tSm+3SZdZlBwjlr68nTMxq2h/jhRw40gU=;
        b=V14HsOzyKjGQ8wWekVnFc4IbHZyfQILxvlT1K2wXNwKcJ1JAVxSv4puEzbSW9N960Q
         ExzjgP9TrA1hOPoyutUGQj0oeljAVK7PfnmZVgaUTaYg2k70yOQ8fwSq0WtwpJ9ak8Nt
         72iHDwteekMbShVZhkKM0oREmi2LirD28Ate8+8YUPxTGUMzazxw4e4ltiSkbb/onwdh
         QtGwTNr8sNGzaIEtJX4P1C2d29M/tKM16Kf8xioAxkQzSQde0IcpWQPP6BiZKKT57AIw
         KiNaCS3mny2E4pofeZLCPK57FJwMmw6JQiSTRPfIJ4rQ454W8cQgCrB+cVCMBGXAKnki
         PaSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720118; x=1798324918;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6CXxydvQF3tSm+3SZdZlBwjlr68nTMxq2h/jhRw40gU=;
        b=G1dClU5knXFYwBaXI0UYiSepIoMWUM+A8/vrlUL48ZcDC+ApGu0jpMxSVegSckJMKS
         Sb0Lw+muj7BBGX/h79c0Z8PF/Fq5p1mG91Qx4KaMwNLXBwdzxxTcB/4ypvrJIYQ+dNV+
         d7YthJeD9N7y/j9OlbaqZdLJQyvokYizBEQih2wJCgvZufMa7jzdjf7GGW58HceM8/EI
         JXCz2RLbQdr+hBRE8yEt4rdPaqUV/ggQanOfzGhU45S90yDtBlHpEan22CzW/TBx7t8A
         JiDu4e78+JvKFLu8R+2Ol58FO3C5HVfcQdur3DRnT9TfRfwm3yJXJ2SAz7cbM02OuVbZ
         SMog==
X-Forwarded-Encrypted: i=1; AL+hErFSj3pUbl6AFphwhLwUUcB/Tvv1ytIYaOD1S9nBCNFwpQupVkWR/WYClqvFwKASHffjKW7NXFfekuNeHMEmxQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFx+q3whAJdi6hjtOmC7xYebo1hpUkvgry1V//1cBgyEZZXfvgk
	pJeuLCioZ4KhSo0FMKOXXeRa+n0/z6qbY5pUQzuvHx7Vqt87neAhtE2O
X-Gm-Gg: AZFdTZfARgLRPA4fmJLS09rxGVxMjcekevdDbiwyPEUMyLaZXKltf19PrJH1XfUlUFs
	F0U/dSmPkRuDC6QNWbbMPk+357RKd6iwpyHnebaO/UNwR/JpJYf+tiNlnrXTWMCtAn7ZUBrFCg6
	U7q2vTBPTqApy7AcOQ5ZaAgGoZXwiClzKSP/r/TCE+cmInegEGTKS2fqOP3uaNRKLG2iWFnCaEW
	81idKxpOzp6bQ4FU3z0/nkY1TOQ70WcWHlojLPtVJUFtF9r4Ay6N8qdq6FTU/nBbapRhr9k/rgR
	b6qGOzypGZvKBwABcYN5PzCVxu1LfPiujWmDps+lXw3ofBZ07kXXreCONoF2mXGY6PtmG8TwGLJ
	rh2p0/N8HZ1wm6/7a9BWuDxdM95U7krQat+ZRUnQvHKPoW4VFGx8i1Oidyvm6MbaBsnDHiIXord
	pXMSWiadKdLRPUM3MitZZv7l6fv+b4aAkEebSykgQxlbEMEpVbN/G1tz+av5aqrGxFXDT65KObU
	lbntTAfqGPwoCF8PQ/qGzKHklz3u8sK7v5doGb8HozVyZ5b45csaoiaqFEvUcKqMmcLQ2eI4W09
	psCt9DfYA9W57WoidO4HxXt4KO/Pp415jDk4SLCwqKR/BxCRtG912mbfvWzShG3G3/WptQmM1B3
	LWt9vWOWRbzT9RIWEgCCK+IVgatVHDec/YF3zrKJTo3j74B6WUb0Pbwr6Xuqe/PXNv/eyRhWuSa
	/sCF2HS3XwrAG1dAbhbTuE0xPoFo99eFXVBmoL3tE4YCgzQibMWaZos7Il6dFjvAYHOjdRxSrlj
	Y/P
X-Received: by 2002:a05:6870:208:b0:48f:e0f6:bd5c with SMTP id 586e51a60fabf-5121ba74cdemr2309596fac.45.1797720118239;
        Sat, 19 Dec 2026 14:41:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:41 -0700
Subject: [PATCH v5 10/25] clk: mediatek: Restore the bypassed mux parent
 only for its clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-10-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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
X-CRM114-CacheID: sfid-20261219_144159_185847_041DFC67 
X-CRM114-Status: GOOD (  15.62  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>
Cc: Miles Chen <miles.chen@mediatek.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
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



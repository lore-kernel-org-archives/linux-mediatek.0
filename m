Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF64606B434
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 02:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fhU49byv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mygdYUdM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=; b=fhU49byvwgVyho
	8LePiXFJ8CPR68v0m4gPTHeEUdAw5l7gkxuKLFDlFzNgxvwj01DpSvY7rpbksFY5yJTZ4K9t+dhL3
	7pgi4sMwuMEpQ6KyqQbXUzoetOSCxsBGxVfYjOVyheb0UDL4Tw5F/WTz93rUsZ8YDnMePZWfF/9PP
	AwW68wLrcXAgSuYddn7U+TbWX/LP6CAWiOBFYtHkyh3+SxYBsY+0X8+R6/MNhniE8es83R5MvR90W
	RtfNs5KbOkCi93VeCdN3j9v3Q30OnQiMgDgQcSYV9E6RkkxEKhNe6H5fALmlq1tMDFwqeA3jmMR2d
	eYQAx+6dIWAJ/wZKli/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvdU-0000000612N-0BBj;
	Mon, 14 Dec 2026 02:17:56 +0000
Received: from mail-oa1-x2c.google.com ([2001:4860:4864:20::2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvdF-000000060oB-0X4M
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 02:17:43 +0000
Received: by mail-oa1-x2c.google.com with SMTP id 586e51a60fabf-4d3796f9f13so1572619fac.2
        for <linux-mediatek@lists.infradead.org>; Sun, 13 Dec 2026 18:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214660; x=1797819460; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
        b=mygdYUdM3HpiQ4/cjXs+Y70lHG64MtdR+lWaefo8kkmAv7ysi4gU9i1ov9rWVExiM2
         hg1UA6A9uJ5qdRV9ijBkHsBm2h2LlT6oBHxvKp4Q8tJvWt/hNdn7plh0iv3cuh6qrgyK
         6psra00ICzNJ7v26b4//3h6I1AcNsD+IyLP7ByEw8ZWUCJFcSQpj2CzBBELBobvUuK7S
         nnXPa7M/yPg6nghdxUrlS96ugXSOPVq+cnMEVmv2udoB5JW33PFF+PMBmpnt7LMaRUxp
         CtRVE0RiMFGihTrSgayDMNTIeklgXQxEvSgWWPRQCTu97xTCXIWQCvHXJK9g5xnrRGqp
         gI+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214660; x=1797819460;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
        b=ZiEhy+l3AheQUqiDNWxgtMI8HZIP7/np3qRLqdnZZFxKCYQ2qFla8xCSiFubnhVgd3
         5QtVJCrd/w7XB7fwPO3T9MNBRdf/4e8ZBMLB+IjIz2TjtlcGLvEH9C3B/NrmQ4msdRRg
         2Pq8EUuJR8iXw5iu5KGURNMgrOWkPfVOgiUjVkhNSIKoLIfMref1FufN6Qyp6nqx2oOy
         uNbW14pXnRgfMVFyA7i710IO4FCkZmLNOqA50HipJWE1QO/0mI2gKFWWwnythNH/6cgF
         F2S5Aca5JcBLW7d8+vQkuNnj/n6zZEyqNx5xat6lqP0IdGYG6uknJwCJU4CyX9IJT6gK
         9Zgw==
X-Forwarded-Encrypted: i=1; AL+hErHdzey8vcMhwZthJHBa1KLw0TgAFXnQQXnqT6Xf2MY1NZ4aDda1aQdPUk42tYuOA150GUKlUx+qmELo4K/9VA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGPFlWp1Lh+431tDJDPH2oRl2iSOXm/O9T/ahmYhHxaEiNFmld9
	0ocb4u6RgUTd9CZi08Buh/8g90CXiUPXuL+Qr8GUE6cLzHnaLONH+P4d
X-Gm-Gg: AZFdTZf+OU1EQFdO2s6xS1SXeihr1l0eA9p0fn9S6PbmwYycvcCwjQ+vN2DuEyHy6qt
	NFfF9lwp5tbYPFuPxyQ+JqDWF22KyYbPwarLoiHl+QLyIGLIHogA82fhDKMQqYWzylvkY5cxxfc
	D0gX6pL2JpXxmoIraId/JDPgEPjb+nSy0RiRyPN5A9JieP0rqAuhfEcJWnxQpcOoWJHqwHGv4AQ
	ZXBLu370suG4Nsy/6K28VlX3DTTh7mF9Lifs039ejvDPnzJ8xRlB4crlaTESG4qYbBmJCxmnIZl
	Oa4kx8jU/kkmFIQulytiNIq3tUtNT2thNFiggi3jcV8C0foG1pMLamgmjcvGENdbLumYmd+w4oy
	9zZ8zPiPLTEbb6uVVVTQ2eYqV1Vu7fA/YAOyYGgf1EUh6mcJI8GqjNMxden1M4YhKYoAdn/hvTd
	V/suKmhaNKg1dSPfUEGkawthaD9I3PP2YUv/0IPI5pqalDwwr/uk7572xNe/Da9B1qJ4bGrp68q
	5qRrm/g+TYN9q2nUbSJKdWEO2Q8Yz+AhEA7Mp2pY20iONzr9NeZNpai5/n8jb3lsxXyMa/adIDR
	TYT+AYXqzo2F97PM3uGr+GiAI13MsJHxxvKxkDJOejSZ5umJH0CYqul989Zb7W+u+qvS2Ue0xWI
	LuRswBs/KETc684370pNT4JXPAs/2z2awE3e3uF9IwYRPdJo/1EX/KkFXa5zjDbbq01rFcQ8/xQ
	N+ikEDazfJPZ94s6J3GBaccW7hq85k5mEuJoR12zCwDyEdhVjwcyqE8anAOu/GPTb+P6qr0+cez
	Rs=
X-Received: by 2002:a05:6870:2f14:b0:49e:45d7:f3c with SMTP id 586e51a60fabf-4fef44cd8f7mr4700537fac.28.1797214660040;
        Sun, 13 Dec 2026 18:17:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:09 -0700
Subject: [PATCH v3 10/19] clk: mediatek: Restore the bypassed mux parent
 only for its clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-10-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, Miles Chen <miles.chen@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181741_241173_D224F68E 
X-CRM114-Status: GOOD (  14.70  )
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
checking that the current parent can be restored. Ignore completions
that do not own that reservation. Report a failed restore without
stopping the remaining completion callbacks.

Fixes: b66add7a74e8 ("clk: mediatek: mux: add clk notifier functions")
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>
Cc: Miles Chen <miles.chen@mediatek.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/mediatek/clk-mux.c | 23 +++++++++++++++++------
 drivers/clk/mediatek/clk-mux.h |  2 ++
 2 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..a1a49a835213 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -414,20 +414,31 @@ static int mtk_clk_mux_notifier_cb(struct notifier_block *nb,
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



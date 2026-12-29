Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC2C60A2625
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 01:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B5BXFYP5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VH3WCyGw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=; b=B5BXFYP591+BN0
	Ovr1Puh9L/iUQbyxAYRaYkPmPhXCYfb+efPIMZVATHZwesn3CH5V2npRfT52E/1KPUD9UoZ6jiHxP
	fhQ2lUVv5SzZHdtN0C8AQOEYL/bjvG9LtlmRjOK3quXJP0ESApuY29paaWgGgnMYHgO7wgi8z8VEl
	sScwnVgIELk2vJ+ldHOvvMraw1tyxJJywTeGilJVIleeHkeliE0M9nwCuueeS32LRPNG+cqz9V4to
	TCPx71CY3xBVOYUBqcttVpbt+NRDxo5PwGk/uPpdtwBzqIfA3JwBfT6FKg1PE/YdDQtx0f3eN0w6U
	ADFS5bBXDRMiMGAULGtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLb4-00000003Dq6-2N7j;
	Tue, 29 Dec 2026 01:01:50 +0000
Received: from mail-oo1-xc2d.google.com ([2607:f8b0:4864:20::c2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLb1-00000003Dn2-3UW5
	for linux-mediatek@lists.infradead.org;
	Tue, 29 Dec 2026 01:01:49 +0000
Received: by mail-oo1-xc2d.google.com with SMTP id 006d021491bc7-732d3364b75so3238521eaf.3
        for <linux-mediatek@lists.infradead.org>; Mon, 28 Dec 2026 17:01:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506107; x=1799110907; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=;
        b=VH3WCyGwV552NU2MxvZKnqWSXQg79qntQ02WbLgfTO7QtZP1T9ohg8Z0sLXBhBoNGH
         rigZpP/+OUvkfGlnLiHzNBGLEq1+s5oIGyx+gjdH3EloqCclVNFI29Zan5z+8LNPY/v1
         CzihXt8uyR/3+mj1dAwLpfKQu35KAANMvcSBLH2QnPypQY30w9MX0JbQnahCnCWw4Dvw
         KciRmmSuub4uIF7cvW78zhNtYcKkO4P7+K5WgMGk5IqIf4/A5TTIMXyYNwmW/U1+cOer
         Hl6j1iarQWqUWgccVra86Ssi9kI4sjnhV0hhRphn7jEetjirTPmDYp5LdUMWWqeoQb9L
         KVPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506107; x=1799110907;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=;
        b=f4lXkz6XwxrzrI4s6ldUQvUuGJemvvwJoITdEWbakQxpwogRZLVg7f5qlkU8a6QK44
         QYHaPpBJz04ziUFj3gc5L5e0rH8OOgN1bb7hFcOCdsIwsrcJsizaXqyb0BdLZ3CourJt
         K0yZjNdN9XoE5uuI0+uXsJoqsHVnf+4rQ+aJzkPdMSYY0cbF6KgxZIEP1g9Pp9SpHtND
         PDfNrxPtseU1ONell30G68IF9goBIehEkvG3Rx00Gm+hcytLX2pzAr93cZoqVxJ83Y+r
         Bc72OjMry/VwV7F8Zwo7JN561h3N0LI1kmxu4rarXbJShxLfcCXrr1ODartcKcb/Z/p4
         Ge+g==
X-Forwarded-Encrypted: i=1; AL+hErFJixwns5atWiTueQJ20emnBeMmsh3x9iXmdsek+qOQ3TtkCJzCnFgpC8WztGD+QYJ5ip998C5I4qtQvftBAA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEgXSVCdMMtraaIi4PYoUn8t2Hi3NXI9VGvQz5LpAjKfis1XB4r
	mKU/ZlRIWm+XKWAC3gjy303mYfO3xMsrnnvhrCoBrwD2hbfYTQHiB9zN
X-Gm-Gg: AZFdTZe7Xt1HshcTBlaWaPAUjD1CF7MoMdQ4Vzt+QtlN9nSYYl1fjhI2zUQAEhEAQW3
	cUjCSQo9Ep1XZyPzRPu4sd+H8zXZ3I4pXX+Ur+vc7hgK8R8MTFSAl43YYaqtBmSA72nhvsvS1Hw
	DYRgNdWGDjUeoDtukir3Kxpj92zy0xXjFn08MmcicpPMqJfhB/+nq3ZvwhTbRQKXd1KFAJ/y+D5
	2gwSCx4y539oTtA9Cf9WYdM+ASsH1D3TFlFawMMwNVFQUathkk57hU52BTbymJKxFKtQot7t+Tw
	cI/bhA3Tzt+bxESCxhMyIOyYv3kiJd2SCLhkh/73bEeXk6Dunb+zz9FELaH8ILE1hnKCBBFzi3p
	dVWyfm99m0/7yvc5VHXkrPu6HiZrz2Uo3IVcOIze3eKADKpo2+yLqISaz/b1rD/rhIXSZRc3iqC
	aXMA/pftzIKycnz7a2XJPOk8tZG8rx518rKlChgg2nlGbssxHXQ3Uvl0xYY7NHgT65lOZavOra6
	dE5mvr+6T74v1tWjso4TjngJ4/f0W7B8IdBoqRCv3FHn4/38dbvw5tJ3eNKIq3yPf9l7GkheQPj
	nxI1l5E9wWHQYoDgZchhH3Qz8N0FOCPjJ2Ru1pGknECFTqrMlwktEmH2XcLkspTwIByFMSMMZr4
	rtRMkWa6lOVBT6R5UT5003rYQwbWT/GXqEbWWB9ObM3k7Wfbjg7gA+2S9iL3yv0Z52zomO12EEY
	LTD0+TqmV9IWqmSRZfvUnARuXF/nlKHwMHliWbug+fjOKTKhPtlDbkSpZWtAjOyzdaCSI5nKM+f
	xjCo9DC80grLohOGswpoAR4jQ==
X-Received: by 2002:a05:6820:708c:10b0:733:8151:e925 with SMTP id 006d021491bc7-73ac45c5d0cmr11203093eaf.20.1798506106779;
        Mon, 28 Dec 2026 17:01:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:17 -0700
Subject: [PATCH v6 10/25] clk: mediatek: Restore the bypassed mux parent
 only for its clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-10-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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
X-CRM114-CacheID: sfid-20261228_170147_908231_FDA069AE 
X-CRM114-Status: GOOD (  15.28  )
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



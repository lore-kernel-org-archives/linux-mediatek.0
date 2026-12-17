Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A25D606A681
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 01:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qqMiejW+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ueDbxkK/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PDJ1TjTQOTHBEmY+LI0Ip1znFrTPHu8HxfK20zdCjGM=; b=qqMiejW+WBzcIuerQZvOi0AGi4
	7P8uqo5puUqmzyPDbw6q0ZxDYcaY6/CoVNhW5C5ISEbXJswG0pXveTYD2l5JO69JOPqhDgCoYKH4L
	VMa/6i2lTuxX+nbVe6NPKp7nqTAu9Wh8X1oJ0DOBycbWCL7N4G5a3glI6zISTQWfZ9At873/tQb8S
	fxKLtykEJHw2fyvA3ncjqb9I5wHdtW1OttPxCDN7YY3cEOWlYLwmu/Y71i4WWdrlh5NztT3FVuCLf
	KMqiUVHt6YR7WdXOSdjn3ne4rld9XFY09IMFyUe/v59fgStgMkQOIBMNI0PciNiNyDGZngBjTBbL/
	Kz8rqcgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe08t-0000000FSiK-0vnO;
	Thu, 17 Dec 2026 01:18:47 +0000
Received: from mail-oo2-x02.google.com ([2607:f8b0:4864:31::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe08q-0000000FSfx-30CW
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 01:18:46 +0000
Received: by mail-oo2-x02.google.com with SMTP id 46e09a7af769-849c2965b9eso41483a34.1
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 17:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797470323; x=1798075123; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PDJ1TjTQOTHBEmY+LI0Ip1znFrTPHu8HxfK20zdCjGM=;
        b=ueDbxkK/FQh2kasWGzHEvfCv/BP2AdBmBzD08xjqI58w7oi4UTIOZT57v8vIEBV22x
         Hn0Ihk1lSJyyTdmtSbWTFrdscXJpeztvLuWRhrzB1Rhjq0L2PJLalwfYTR3OB6U4cEf3
         X1d1Rzs5LObr5384peaNaDgqxgpl0TfDqxArNL7VYnquoOGsosNFTEMxXuzs2JzGCtN6
         NNLal6WnbdopKYWuG+Dmfd1wGIBCvXHUYj2dE9ZSUKhCYwp8DyIjW9f6gqoXaRFRLdYg
         Sl3K18BBahTaSCM65gckIIolOCP5F+TGLZOI3zXbe4O8wvG68n/6T8tCKhjbjsiZfmNd
         Oj4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470323; x=1798075123;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PDJ1TjTQOTHBEmY+LI0Ip1znFrTPHu8HxfK20zdCjGM=;
        b=hrIeDTwHzk0xLrnY5CErk6hVQTqgMCtVpC0suKjpd8uZ1sfkTeV3l/nyK2AcQJj7jB
         Kv3SI5pAMr5R51UgSoFuVz0AOip4R7EHkbHNapy9geoScYXjCN/OuONBbgnbD/mY1SU2
         Udr3BEwtuLdvKYknvwimzlDPZ7LG7kj2nRkvpVIJPLiLm9mf4OQkJ5WY/SsugrGqk1ox
         RDwSmTweAAAPlVR9NLFTwWhedLOB9a8x7utCNkq749/kAbauBvnU4Otw/slWa8VrZbXA
         bhtW4bnwg+nIE44NmdVqLP3RmERWWFqzixj3EVGDJqqfoOWKM9tNkBYrFEGDnXkPoSj9
         YhBg==
X-Forwarded-Encrypted: i=1; AL+hErE3C3CvesmwDqFTnkX6dA0Efi61ni0roCFU+fFdWCrDiHmSKm9EepB8OY/IEH9MXN1xcnB7XZ9W2WZeSE4xQw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFxRaWmJ1ciy2nmJfrCqLCjuzPHeBv127FaoaqIsBpgQ+AOxGr0
	t6V4RWPXrgk87sbQWnYYxu3KGe6sr9caCPOZfKjpWYwaIxKN576oc8OO
X-Gm-Gg: AZFdTZe8nenbVxI3HPpHsgLGUpScrCHUDR30U+4mnUxsdlGSdS0anpyJWbptpcj4WTb
	JhZH0mHa83gLdUJDCxn8DShJ5DRIiKBULtMKPpvarCLr4sU3QOoTicikPbU7hQlJgMEDNrf7C59
	y8LPl1And0oFyGSx+Un6q4V49EFiDElfC6e7MIlsO3nUtFuyEE4swpF/SY+TnFm1/yPF6nKVxF7
	POA7q2scht64K7Pf/dSNNuie9SRgGDQqa2cosrXwVBk+XTqlxtx002CAErzRhXEJQHbrquWA/b0
	SnmXYckSd1wqvt7/1XKpTvO1Sq1kShGA3QwUgzFL1COPoaSIbPdG2uTfuc9BeiSVVkd/E3NZlzF
	q4saH7C8KfLzTy64krZr0HvD0f++/07NEMwJbyUI3zXAolSwkhDw4tCLzsIvTtWNunI/BTfGzjn
	wHK8Nd608+xddjSAXeicYtBffvcGo0+RovsNTUeE70BnCRHBjBrc/hlqrdc1XbIr3LPjnjgcdwX
	FAP/cLBS4WfVF96zKuzYehvROuKGQquiYKE3h9O9TNwl5jFfhU+5EoBVPb/7rXcryniSnpB6xVf
	U8MGjsb1VlmMjorxVHB+DGPRh04a2u/G2P61f1CtFBtw0A==
X-Received: by 2002:a05:6830:b12:b0:863:43a6:244c with SMTP id 46e09a7af769-866304bb5e2mr330335a34.6.1797470323620;
        Wed, 16 Dec 2026 17:18:43 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::d500])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm7388015a34.23.2026.12.16.17.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:43 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Wed, 16 Dec 2026 19:18:33 -0600
Subject: [PATCH] drm/mediatek: mtk_hdmi_v2: Mark the bridge enabled before
 signalling plug-in
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-rbrue-sheldon-upstreaming-mtk-hdmi-v2-eld-v1-1-d42e1a982933@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQqDMAwA0KuUfBuoGRTXq4x9qI02zFZJVAbi3
 Qd7F3gXGKuwQXQXKJ9islaIrm0cjLmvM6MkiA7IU2g9BdRBD0bLvKS14rHZrtwXqTOW/YM5FcG
 TkJeElKgb2YfH0wdoHGzKk3z/1+t93z/ihOyvewAAAA==
X-Change-ID: 20261026-rbrue-sheldon-upstreaming-mtk-hdmi-v2-eld-2d28ce063906
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>, 
 CK Hu <ck.hu@mediatek.com>
Cc: dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797470322; l=1576;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=4ZYvZTnnEZdHwVVHIvQL3SYEtlN3t3rUac7koVtmjus=;
 b=265e5DQaQC32CspZLpuWVDjmZQYM59SXzTb/bQ6wHm8JAeTXJerXa7+Lib3g9hxTiOiUcZdie
 rTt7cxycOuYBgsw1PFa/EL0jbkhwV6oOQS0YQeUaVnxMuZ2LwYx6f1L
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_171844_775599_19FE7C4D 
X-CRM114-Status: GOOD (  11.08  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hdmi-codec reads the ELD in its plugged callback, but
mtk_hdmi_audio_get_eld() returns zeros until hdmi->enabled is set, and
atomic_enable() sets it only after signalling the plug-in. The ELD
control then stays empty until a stream is opened. Set hdmi->enabled
first.

Fixes: 8d0f79886273 ("drm/mediatek: Introduce HDMI/DDC v2 for MT8195/MT8188")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Tested on the MT8695 (Fire TV Stick 3rd gen, not upstream yet), whose
HDMI block is a variant of MT8195's: after a replug the ELD names the TV
with no stream open. Not tested on MT8195 or MT8188.

This patch was developed with the help of an LLM coding assistant.
---
 drivers/gpu/drm/mediatek/mtk_hdmi_v2.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi_v2.c b/drivers/gpu/drm/mediatek/mtk_hdmi_v2.c
index f0277fcf3345..ad027f593157 100644
--- a/drivers/gpu/drm/mediatek/mtk_hdmi_v2.c
+++ b/drivers/gpu/drm/mediatek/mtk_hdmi_v2.c
@@ -1062,10 +1062,10 @@ static void mtk_hdmi_v2_bridge_enable(struct drm_bridge *bridge,
 
 	mtk_hdmi_v2_hw_vid_mute(hdmi, false);
 
+	hdmi->enabled = true;
+
 	/* signal the connect event to audio codec */
 	mtk_hdmi_v2_handle_plugged_change(hdmi, true);
-
-	hdmi->enabled = true;
 }
 
 static void mtk_hdmi_v2_bridge_disable(struct drm_bridge *bridge,

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261026-rbrue-sheldon-upstreaming-mtk-hdmi-v2-eld-2d28ce063906

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>



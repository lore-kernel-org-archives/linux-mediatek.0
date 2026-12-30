Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B354F606A682
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 08:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tJtYP3Nu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0VRnlxMm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=; b=tJtYP3Nucs8zon
	0RsfxO5gnhss8u+eRHCMn9qiixg6wfhXPwzlZ6y/6yKOjvwCUpPOP+LxkSyumdjIN9N7HO92V7/5G
	Pcm7ZY4Jc38/53xKtH1UMfovoFZC/z+OmAPUpfSDH9WKJei+uTxa+mMfnWg+lsb6+O6THG6VE/V1/
	S1p/A3jTddd/PLNj0UlxkS6JH8QlTuqG4CLd74BXD2zp5Zwi0vEc16RBTuhrltwbu7/FUc66JV6w1
	1YQNmLdf3gVFM0wmCu4/VVa0FotFutc5Z+8O1WMAnF55/w6bqYFH6sm24wigvIFCgo3eFp8UraTHI
	657BL7f2AhMIcCmMfu5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipI8-00000005GEl-1goE;
	Wed, 30 Dec 2026 08:44:16 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipI4-00000005GAT-1uWZ
	for linux-mediatek@lists.infradead.org;
	Wed, 30 Dec 2026 08:44:14 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so45655315e9.3
        for <linux-mediatek@lists.infradead.org>; Wed, 30 Dec 2026 00:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620251; x=1799225051; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=0VRnlxMm5+MEEqVx3hZmlElYIJw7mUxNgFR6K7X+L0t3QEvWaMYulK1qTsI0UItN2a
         0SLDCItUAW5n9ttVsJurhD6tbojKYHfffPxKkISmFNYPafpvaeNO+eSJ1cFEcasyIftI
         IaevP2n7MZSprTffh4ITJppOI48cKU4YKuZe+aj1qdcgBIswD4Ifmr0uNmSNn/fXWrgq
         4GUiQMwz7RWbZoJkIJgvZOfUyT1gbqVLiU5FDy3WyNgPZj29lhCOPyoeyBN5uB4vSmEl
         u8+JwG879EZmwfK7sPcCnsQ/4xezeWV2Kf8ehtY/cccvljOxFCMjRWvMURCg4l26aif8
         KEkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620251; x=1799225051;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=kNFTQNoxY/4XKh7A9p25Y5MjIUj/mltbU0hsTqL4lDyM1C6qpCrP9WVUawaGnn5V5P
         aUp2Vw3hUdaEQ3MwKn7dRSbK/GR5kYha/KyklJcF15fxMJVXEynuhG8Id45En3snbTXU
         blMW9MCD2i2iXsM1yS7KgQij3T7qbdPJSw8X2VFUyBdrLWmigRgaAqNm/s9jGkFzBmiI
         FheA8crfHmnCSyXoE/xr7h6i3O5+AAUiSMBwFlmyM4d6mUJiP0PiC/3lZ4rflVxAB9pC
         ylCLw81JdxnpmhKObWaAIAbeycxdMvcotAzlkt8mYbcJ1b6zlrDDb6iuHPxNmV/qInKu
         XNmw==
X-Forwarded-Encrypted: i=1; AL+hErEJTDVcTjVpOXPraXkgtS4KRlmQFqlNfP2xJvynCPN2HFraLQ98OTO4qiyR/sld3o79tn1Xm0YPZdTEX2WQiw==@lists.infradead.org
X-Gm-Message-State: AB4q+uELYR9Brl/PaXTXT9kmJtsX9WXMj+PERf+LGXyP9oYlvVCRvbzk
	lK1EARvo8nFetNyDeNypYpP3chr/+ZAIaa5n+cxo0IXsL7QiBvr9EFo1
X-Gm-Gg: AZFdTZfw91xoALEMKmSy48sQo/PTkN/D5eqSwgfZ2zw9hNePl6mCCn7t03ugvntbmaO
	cjRzsrf8jI+N+gNozRVdBTn2p+4YMKiaimybke/uqSiIDkJQrCq0CypuOUNtH0i5wXUq/flQBp5
	NSlnA4AjHTluUOGogXDc9YmIgs4cUJ2scPH86o/Hz3GgfPxwnou7sfMfk+XLIPb4KZtGtX6CUKd
	O43Jz2QEz5j4bZ93J1JrBXrN42N9VdHf/d0V5meXniqfiFC5leuLs0QbfaGN3vJV8/RMxBAmBw7
	FAxRgu178EQJTsv4qBqkyD/KJ9iyIBodqDnBI/GGVrttlTEVXxNnPRoDcaafXNcdodlMw4WwnEf
	CKLzu9UjNnpbeCVaaICUPyiL8/zAsMIyI4zkiWh0pzMD+Y+Se1Gz6/tZmQHxO6dEUBj5z4E9BrJ
	h8Y8T0Z+7GZXq17e6spIuFgZGaFMjfVSPboGW/2qaagD85H8enHNozJcmubvx7XLS3Zz5/f0sq8
	j8WFLhiC0La+G85oOSzfPE63dFncUOR9AwYNQcIJFMeK5L3YnnD8enkbaY5OqPsvBe53qt6of7O
	HvbruldqvPaWhMo4XioPwnBi0PR0zUVPexhof39pbzRMjkiEhnrVZQ==
X-Received: by 2002:a05:600c:46cd:b0:4bd:d4b0:c688 with SMTP id 5b1f17b1804b1-4bdd4b0c6e3mr464689045e9.8.1798620250835;
        Wed, 30 Dec 2026 00:44:10 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:5f3f:9d9e:f00:5c36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm693728185e9.7.2026.12.30.00.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:44:10 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Wed, 30 Dec 2026 09:44:04 +0100
Subject: [PATCH v2 1/3] ASoC: dt-bindings: mediatek,mt8188-mt6359: add
 WM8962 sound card
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mtkaudio-v2-1-ebe7539ac293@gmail.com>
References: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
In-Reply-To: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798620249; l=1117;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=KsOCGNB90cUPFZjCNjwE3Go7gSXUGjCiCDklkTgVqjE=;
 b=aGs+wLG1P9+0vQTirJslXFrdF+tz02F8OS45Iog6+OWkySVgylr32he1ggnY2I3M8iYceMIqr
 0piszllzf80BAmp/J86H9cgKSpiZrSydliFOMWhHswMBIDJYPJrs/MU
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_004412_565668_9A67F116 
X-CRM114-Status: GOOD (  10.16  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the "mediatek,mt8188-wm8962" compatible for MT8188 family boards
which use a Wolfson WM8962 codec over I2S, such as the Tungsten510 and
Tungsten700 SMARC modules.

A separate compatible is needed as the machine driver has to expose a
different set of card controls for this codec.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
index 539de75eb20d..9e1da39dd03c 100644
--- a/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
+++ b/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
@@ -20,6 +20,7 @@ properties:
           - mediatek,mt8188-mt6359-evb
           - mediatek,mt8188-nau8825
           - mediatek,mt8188-rt5682s
+          - mediatek,mt8188-wm8962
       - items:
           - const: mediatek,mt8390-mt6359-evk
           - const: mediatek,mt8188-mt6359-evb

-- 
2.43.0



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29680606A330
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GXwUORVm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZPfyDq5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=; b=GXwUORVm/lH1Ge
	U+3c3wOwakcfMz2MiVegfBuiQ62CQx1XGsIFUeXctvCcK5Sq2hg+ynTUprQEAPZZJDXfw+gUa1BxX
	OZFJG6HG4NcWVbXt34gfP8LPrH7Y9/Rux10uEr1jnajOsFBf9jBMuZYniCRXyiMzyd4oZAp1WHwk2
	aeERiRvglgJ6+0TaqPTdE25HwN0cf8Gf19k7chEL0Wd1nP022GRlvL3Jk/lbl6Ul0hXmkAMB73wpL
	8U76MBYN6UkwvaR2KCm2MnkEvo2brO3oBjpzQdtHQm8SdwQgs38Zu0mfjEPdfynOCA8HA08dnUO8k
	bacnnwuPRAwd4R+5j6OQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0b-00000006Yqa-3W1Q;
	Mon, 07 Dec 2026 16:56:13 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0X-00000006YkT-4At6
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 16:56:11 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso30280555e9.1
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 08:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662568; x=1797267368; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=;
        b=XZPfyDq5FzxEr8PDcrZXjqyqXUQLTf8290IAV/w1rYquyPaA20MXcir/YaDfFv/K1s
         yUigirLHgPc3rdj1P9kF8r1jNnzMkqQrr4m8Rf7UDv8+ZM0fyrWwSHXG2SPmxpZgXqIu
         NWObSgdNENfScY/ILGLN+l0F9oZw9+sPlNC5e53g3ov13LWPWeUMqxw8oq/5X4uQMCTE
         iCzdjwV7VFnkVDdxK0tZCnFBAleoCxIO155Pi/MVz1fADd5N+MYwIYm1CiPz8ynvASuf
         ylmhC8Rl3UIO0HjnbC1sA71Zi2VxpPz2fhYO8WkoFWKGMamImfObsN8stgx2zr0c3EGb
         xtIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662568; x=1797267368;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=;
        b=cI+3m2lPGXAi44UlTAW3Nkw+3ioAxKato25JgggKURMR5nBURyGNE5RKjMYNYjtiBa
         HqqXIk5kvgVa2YD3vr7bHoOlZZBHCGuYWl22sGVkUP/4W/e6uow/GasyzIw9hnmAabUL
         TMjM354/rwVYnjRAUpJKRq8m/oihlpBr/SsyDC57oxv5QEkAAHkmj/DL1nz9vAyYu3LX
         lWIXz6PS3OyqSyBwMnhqqOZsvNmd7f0TMykadRBC2X2bLLyMtiy98n0BwIxOiBGUQ7lu
         LdIsX9QqdInzAiLMMmzF7PFWTOqZFvtMWE1EQ4k0byV03phzn7r4NfmoP9+RmautO/Fg
         DrcA==
X-Forwarded-Encrypted: i=1; AL+hErGh7xHXjskZ4Gjh41MYvqd3F39b3XU45fuUDzdKenPshl+fNCPC1HHAm3eAaNhHBMr4OpzG414T3k8nbAWSvQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+1f/T6D9AJPBZu9klFAdctD3jWgR4sCPlOZItvwg/7SUTlGnXp
	AB8RBAAmPSR2UjiEr0JvBFoxab6eiAGsxoZ0h4V8MTkXL++RypO4PIYTu+9MR8pS
X-Gm-Gg: AZFdTZeIluAU1ub9IWingzJIb7/mtM92XeXpagHFPWezpZf1FU2BFSMkxxklkrb3Xsg
	x+UHil46Dltjoh3sdDjE+457hTH+8TgOin0pj6Imcio+L3oAcNgqaLBdsIGlVY+Vs8QSz2UdZnf
	XCLqEHDh/32SOYUoOavZM5fEYGJEQc7AlgcJ3oXbxahj/9h0Cw0hD7T1NdDqCfTPPALmacZdqoA
	zCIvkfb+O06nzG0AOrlv55yt59ZdCW6ejazO3gZdP52aIaecNd/hMYPnurM2QomndA+1eannFdw
	TahDm9L1zFSoQU4pJFtcBVobTL6QwlsXrmxiSH/zjW0RdvBEE0s+sWpfFVikXpXvDFrjNUy4dun
	ATL+NsAd+9lclHbKtZZwnKtYhKgwrmMxi0P/TBdVr1Vu5jFkHyV8AMc8OeTE+VoLUDJ8+iKplq0
	dfb8zuNgI4vK44yDAVfewGiG0I6Q5hvnWFILz6vzih5bazCU4kZ/o1ZZEPPwHbt2EUV38JVlLbn
	rj/2MDnA5grZW5wk5kwLlNYFfPDREJkk1KGYcdK0qzZd1cn5+M0iPFv3PC2m8JR9nu+8gnUhOUg
	gD69r+4SR70ceZxdemRXcVy5EZuWIAaW5fWSh1QkCUuJ2a2X7qKrlxnnL+n8SWFAusRUPzYNkvd
	kgzlSvWc/RKvySgiSqQ==
X-Received: by 2002:a05:600c:4514:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bbeb8d1ff0mr234360235e9.19.1796662568047;
        Mon, 07 Dec 2026 08:56:08 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:07 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:51 +0300
Subject: [PATCH 03/19] dt-bindings: mfd: syscon: Add MediaTek MT6895
 hardware voter
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-3-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_085610_141887_4AE22EDF 
X-CRM114-Status: UNSURE (   8.72  )
X-CRM114-Notice: Please train this message.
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

Document the register block of the MT6895 hardware voter (HWV), which
the MT6895 clock controllers access through the mediatek,hardware-voter
property.

On MT6895 the voter only collects clock votes; the power domains are
switched directly through SCPSYS, so there is no power controller
function to describe, unlike on MT8196.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..85c9f024f23b 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -92,6 +92,7 @@ properties:
               - mediatek,mt2701-pctl-a-syscfg
               - mediatek,mt2712-pctl-a-syscfg
               - mediatek,mt6397-pctl-pmic-syscfg
+              - mediatek,mt6895-hwv
               - mediatek,mt7981-topmisc
               - mediatek,mt7988-topmisc
               - mediatek,mt8135-pctl-a-syscfg

-- 
2.56.1



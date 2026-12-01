Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3CAD606A338
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 20:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cha6VBUv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xr2T/kqB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=; b=cha6VBUvUStiqp
	it73s6ChYoUrmLZ+NmzNuI6aypwkA1iw8ZcPuDM5f0eHHKFMec2Z+ecinB7agP2qOCxn8zN8vW3hB
	hzV3lhfdf10zTuic9loBtJ+OhpGsgDSlU5xkmG8c16rVAz4wtM0oMcruW99mStXVT11KgUHejFv//
	mxsRy0ztCfvETnFOpWYmZ0qz7F32i1Be6sCPrnLgzFH0B0Hdg+9Nq+W1xvrdvVsUWRTeFzXXF5fWq
	vreziV99dlN62uMk+RcSBzQ6n+4BUpPO24dtZP4xZpDH4s7F01UwCqckHYnloQ4fhYmFOu2DiWoMf
	JTOcTKDjG6lJsEYYODrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUBD-00000009IlC-2cnK;
	Tue, 01 Dec 2026 20:10:23 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUBA-00000009IjA-2tZ4
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 20:10:22 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c516a192844so1465483666b.1
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 12:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155819; x=1796760619; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=;
        b=xr2T/kqBpgDjTPG/eCJeRUgiIp5RpXFQ0jgEx4D2Ho7+uZyt6r5RF82MdIEMShVhpT
         XNQzMV1aiFf/nO0TUsYbyhohNucM5UfRj8/vssPzEMrTnEV4HJc/0f0+DH4UHxwODMTs
         ZzQn3c6YsHugjBB5M2nF4UJ6ZeYCP28DwhtpM0Xp8CsUwavPKya/M8eo6H4HaUvR3wRJ
         ppEYuLbLiRTyKw1Id7I+BH7mzgY//vtsP/mP4/3EXNhjILhyUvMTRm0nxcbuVvemYg4f
         9139nRWPDFj+MNWRjSfcJhFjfrgAMvrTbXdV6XowUppTt1o77g9CB5svjEhf7Iol9Jo/
         I8yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155819; x=1796760619;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=;
        b=uqbF2ft6B3a60QA+/Kv5eqzaLGcrU++8EI9WIRPqEcGjE95vtcVg6MtLMIh4FHZuYO
         II5zK9rEA5LMF/dqQ9MKWutAfXbv/i1jQnnpiqjuEqt6Wi7JUdKC/o/GC0dKSDZLBjbO
         5ocI87D+5XbJqSnKeSLSZ0Q/iyAXv5KklMRn55o9fUgK+5ilcYojFuHm1RbTxvsg1mRY
         SZiXh4/TvAQW5bNC5OKOepRa/OY4INu1d6Whwd7AOko2uFW/UCpYu47CvP13ZFQj4d7e
         lgUMm+KZxBaQ44MCN53PE8vs4thGxm6kY91AxT63wHKhh3s1/BmK+UHPPxWwPn4yN2pU
         p5ow==
X-Forwarded-Encrypted: i=1; AL+hErGYoEqeyIYZ7HFk1rFpXSWkWvR97fEUg7V4saWmKgXcLkbHKrPfrh+purKYNfzbRati8EePE0F0PReyArGS6A==@lists.infradead.org
X-Gm-Message-State: APuU4Z9hLv8IhPK/Y3g/y7FCn70SotNiqNg9G6MwXj30naIat7y6GYKy
	U57gWAhOHrcqqWi6MOSKqUUqMon3uV+Tc03C6iH1ltAvR8yNMcv6qzmG
X-Gm-Gg: AZFdTZcGxk6WBgz3SVDUXiq01dr/fTwuS5QeUThm1RwzxejDPqT/kSvMZVPLWKNpjO3
	N2zon0ifxNyLPAtuuHVdzRoeDVjXxVQA2AfvY5FD1Qwvs6pBwqpAAzWEQmtiZnzNikyP66MaUX4
	Bp6a+2iuzqknyrmbZMkbIf0nrxurlkVwC3AgXfJ05j5hCi0PDq08T1WQwxyaFuhGt74gtiT0/Mg
	rnwXoLRjsRFS6dQUZh0IJu+8ZC5jVfxlMJ5HJGwzJZxzp+NKdn16Jhm5wAfxFKiiXWu2yqMWJ75
	fUZFvdxH9L2uU+Cpc66Qgs/MWKwDLzFw44nqfkG37IwmcOSdF5GCvl6AaLkPVrQ15UXPg5JnjLk
	QYFhlxyNj4kWs3QwWiiJV+CT46XdA6ZHUBId3/On3A21/nigBfhth5T16NHLGSw1xR1FVLpzC6j
	l9XAS84jT4/Y3zK3HFFrOJDgehQTEeD1VKkKrFceN6Z8vvskXxmksyHwinzytoPDkcy63BgHvsm
	NldfDrPWRdXTRhbkQMkMcpnPV+Yoxjdn4HsIoiQ4S3fucfZ/BjHce6SDUK5uQp+CxVTyj4LzzOb
	k+5tkiolW4Fa5sIFJ1MYmCNfruf7OByX+vXkvbYGGJQRfhhascwSLVNRK3iGtefEIA==
X-Received: by 2002:a17:906:6412:b0:c51:24eb:e5ed with SMTP id a640c23a62f3a-c513aabb094mr2216652666b.42.1796155818722;
        Tue, 01 Dec 2026 12:10:18 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:18 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:04 +0300
Subject: [PATCH v4 1/6] dt-bindings: arm: mediatek: Add MT6895 and Xiaomi
 Poco X4 GT
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-initial-mt6895-v4-1-a7079f1d94db@gmail.com>
References: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
In-Reply-To: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_121020_749267_97DF12B4 
X-CRM114-Status: UNSURE (   9.02  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the compatible for the MediaTek MT6895 (Dimensity 8000/8100) SoC,
along with the Xiaomi xaga board based on it, which is sold as Xiaomi
Poco X4 GT, Redmi Note 11T Pro/Pro+ and Redmi K50i.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 26f096587631..13e5c31cecba 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -72,6 +72,10 @@ properties:
               - archermind,mt6797-x20-dev
               - mediatek,mt6797-evb
           - const: mediatek,mt6797
+      - items:
+          - enum:
+              - xiaomi,xaga
+          - const: mediatek,mt6895
       - items:
           - enum:
               - bananapi,bpi-r64

-- 
2.56.0



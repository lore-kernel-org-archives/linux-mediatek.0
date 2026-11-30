Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F4D60A262E
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 14:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mOym7Qi3;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aAWMemPW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=; b=mOym7Qi3mXFU0w
	fS3txAIgTfV28TzNvqNnusm0kUP2pBLqOxjmANt4YhdMnSwUvaj4G86NLeYKZC1BJtLdxCWCr1r6d
	rkZXRuKFf7z0Na41iLIUjFpFr/OA99kApWOxVusrJOEt+xCakY6JVrNZY8ZYo2cDSeyIbUFdYBU97
	EM0Y/WSSj4bZ7BuV9baRmlxEhu8JbOLbs6Nu64YTo4b5/SkbVsQgONFHhZw42N/I5EDtjzRai7KTC
	Z6LLlgoKMb1eU8OAP7HgCNq2BWvPlG6mkeJhKjK1bzImTEZ1Y7fg5AZbThYjPUpb4ETuGrky/UJsQ
	qcJn5I9rurEBsiSD4j3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2EP-00000004qkh-02tB;
	Mon, 30 Nov 2026 14:19:49 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2EJ-00000004qhU-3OwY
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 14:19:48 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so72986815e9.0
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 06:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796048382; x=1796653182; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=aAWMemPW5A1+sHw/QoFlVgNKoWYs3dLmQYpdnUE8cDd6TPOodYytlF816LPmX/c0mS
         cTKeaEvca5LgXzSgBIEJoCswX7yGzdOuv9SdJun8ZP53rNL+5EuJ5Gic/7XwGbHPxG7k
         E5OAiYl+6rH4RYww8YscE23imlqYns6F3JuZNNhji3TQbM3T44uFmaGxSvUY3hCoOQmo
         iFQuO6DrQ+osxFJpdlyvv4me8aqK5I3Eu7X6wzmknHqbXbW20AI12yNnaOiJdRn8A+6O
         OpU8WbbCu1uiH99NwxrwoXb3vRVS18DvJxObDYLwjpGa3w8nB/ndRAKwiii2kJu0PYkk
         kagw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048382; x=1796653182;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=mhuHNGiZGwXjU2iizBTIfAV1Id7ESAaz81tJ6ycBgffSIgKEaHv9vRu5k2EA6DOegA
         R/7rkXQolgeJrbz/QRVhk8sHC9+vQBYGW7KdLSMC7qifo/xCiPrVyCaaHRCevVsKanOe
         cMmQrnNkdNspOKy6Th9mP/D1XS0dVdS11NeMyRALRNFg67p+AUau/+61kRk5ux0QeuVR
         j7myBIz+jNpJCqvFdaCPoRQHycyz8gVsvxddJ3WbyOD0LeDZWxQT9rLm39ce/T88qoev
         jcD3JdhIrVf6zdug1koqH6CWKbiQbetSzIe+nZp8NgWsAe3ZstYosYSxT9cw9idLNfcu
         lMXA==
X-Forwarded-Encrypted: i=1; AL+hErE3IA3T6I/UzaCCbjvwcw0gC++ANkvlCem4dZHw7ovK5UxVBp6ZJ5VY6wvFQ518A6tZzqv4z4VEre7eqlXuUw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/9a36aOVKF1ir+zFdqageVmyxFdPeP4StMQo3PZScHYsJRpvz/
	715J8PiGTYrt0BwIkhONz8NOWRZqyHwuY4KIVioiEXZWWTkdMTLXIg3Ktjhg37fquhQ4pxA8NJt
	K3pjTklk=
X-Gm-Gg: AZFdTZf3MXG1SfxPZ0Spj4NzlMsNoWhpD0pxGa87qDoARmtsZGvsXM4QSFNRj+OFJLF
	SuLSsH1byPTyr9Fge/qgzEcgaU544obepOdtRMcTjYlXEc7CX+qcK/+O7kyqOeN2BlWndkiyz6p
	9ACbCN+I5ucIQWrGUH318gwYD2GSw+dD2sYyEJgusSVlutznHajDgQww7TxTE+mjEBJmZiqiAEe
	1MmSqDxt445cb1co7p152G3q4CFnGQOx+nLlaL2RSC3/UAPW/IU0+Uew7p669ixB3pOfdCPq7GE
	8ZQmAr/KRlzGVKLLt0imzQ/oFeEw8+LqXF48lTpQJLzQ/+3kYstpLp0jFcdK/D1n1j6JQnL9jQo
	tPOSdc8RSXQPgAPfAemuQjPdqdeaX9vUNfiDQ73trWyC05Ouv/es4tgaDrIXcF4baqdgrQC1kyN
	nTHMtowgW98lT92zwGJ7B4hpWPHQcbj9zod44VTfaRXNGmfU5dtFX3P19JPL0qFba8nkQ4xyrTz
	AythjuonRmcwJ1WlYEF1yewd6BQv86db32y/gYJRJTPY45A0HGZDejw5Z2Tz47h4xMysVvxcoz1
	t9dhI23SvCB4Gdbb5YrCjE0SAp7ibc3p9Fs2lC00K39q7pgfwM+Cwwt1
X-Received: by 2002:a05:600d:1c:b0:4bb:9dbd:feb7 with SMTP id 5b1f17b1804b1-4bb9dbdff35mr396998435e9.9.1796048382128;
        Mon, 30 Nov 2026 06:19:42 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm624295435e9.2.2026.11.30.06.19.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:41 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 30 Nov 2026 14:19:31 +0000
Subject: [PATCH 1/3] dt-bindings: power: mt8196-gpufreq: Add
 #thermal-sensor-cells
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-mtk-mfg-thermal-v1-1-e0617e26f902@baylibre.com>
References: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
In-Reply-To: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>, 
 Moudy Ho <moudy.ho@mediatek.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_061943_865795_1C70EDB9 
X-CRM114-Status: GOOD (  10.91  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Moudy Ho <moudy.ho@mediatek.com>

The gpufreq binding does not allow #thermal-sensor-cells, which a
thermal zone requires in the node it names as its sensor. A device
tree therefore cannot use the GPU temperature that the GPUEB reports
in a thermal zone without failing the schema check.

Allow the property, with no cells since the node provides one sensor.

Signed-off-by: Moudy Ho <moudy.ho@mediatek.com>
Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml b/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
index ba7f506dee9e..173a5a72ecfd 100644
--- a/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
+++ b/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
@@ -89,6 +89,9 @@ properties:
   "#power-domain-cells":
     const: 0
 
+  "#thermal-sensor-cells":
+    const: 0
+
   shader-present:
     type: object
 
@@ -133,6 +136,7 @@ examples:
         #clock-cells = <1>;
         #nvmem-cell-cells = <0>;
         #power-domain-cells = <0>;
+        #thermal-sensor-cells = <0>;
 
         shader-present {
         };

-- 
2.43.0



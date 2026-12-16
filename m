Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63774606A320
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 15:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qXEMZ8C+;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DrlLVT4S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W0aO4ipShtITlNldVfpZIWLiBYSwfztOwd8OiQ3Wk3g=; b=qXEMZ8C+Z/NATQ
	m/XLWk5a2JorweNyeL9ZDMeHSROUlW/Pk1OT1RkJ5/7laV4d/sSb3ojFeV1NEZ4eB33RjUBf0j8gt
	Cz8mCIff1ymcw4n5jbGUCX+lTe0OvMMB8r49qVrjjQrGjU4eDojJLMB23bVx5K6tfnW2W/SJhX6BG
	p5U9I86Ep2atJsHUFz9ZVn7EgX+SyoYOrJ0SarS0sXus5i7BF7DIiNxNjGldA1eTc8dhI9jq2UKZz
	umlDQc9DJ8Y+kW5+KLyesvLgiSxTB5KnRmysNm48G+nzJBq57ndStJdSBmwAGyJh+F78oGvpwZ4RC
	WiayfYI9RbMSbsBPhSaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrEa-0000000EE1u-0T1u;
	Wed, 16 Dec 2026 15:48:04 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrEI-0000000EDuv-1o5J
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 15:47:51 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1345668f8f.2
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 07:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436064; x=1798040864; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W0aO4ipShtITlNldVfpZIWLiBYSwfztOwd8OiQ3Wk3g=;
        b=DrlLVT4SMVXSOYe8xD+qbZ3ctlBpqzaTtGb3cYnxQAenpX0ulztL/H8YRrKC+17wgn
         Hnt+dUDWoQeBPNrhNuTff5WFxIa9aZcSxlK3iv2/x/mwBFLZhX919b+WPCG4RcbkTVnD
         XxKTC+qEYBOIaG2LLOMeaJBfQoLgjqTM/5hVZ9BsIRwwSG0NzlHSBwAjPP3kSPS+m0nO
         y3vq0u1HIQRtjdET/jMvwHt9q38n7+/+QsEB8ajXlMk9+bwP+Gs/uURqktu2aROwyRqq
         dFboiZl/RJ2VIOiOUAHp5jH8XaKZdFZi0VoOvSuEHe7+7yt6TSywA0EwUFuKsOw+bAT0
         Zyjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436064; x=1798040864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W0aO4ipShtITlNldVfpZIWLiBYSwfztOwd8OiQ3Wk3g=;
        b=TQyX2QwvdrkhEHxt/T5RYW0IxpGVPOt6Nn1nYjWFpqfkRypdyQgKE4+6ae8eK2Qq5f
         MmGDF8ZemdfsntfYyuIj9ubqHqgukv/CVgaOonkEG7apNCJrabo1Ha7VVbsWa8iA0TYd
         p5DBwHFBhhdUz3QTqlv9i5tvPXOZcBZQXG6ubXJ1IzbS3X2XpXYRQWG8NfjKIErrBD3t
         kLSmQ9BiW6zTr1tQdVyAiJZ/+pH9DFbTIxNnO44H85kQOVGah9bx34rktDIi/rjkTJhM
         0Kgp/iWP/Vv3FWxzRayCTFXrigJz/Tq7rQp+yNTk9lLV/icadhFZEM7bJbWA/VmgayxW
         Fbkw==
X-Forwarded-Encrypted: i=1; AL+hErHdauh+cr7E0kVq5BIOmfYGZJ144RAQRec2mj0k/xbaEmg079T+Fkb4xN5GtbSPfqKXrnse6V48fR8YXeYnfA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFa4lDM22XhFM923PD7sqnjzamF+7M8/x6eX+HvoMrt97yFDvB3
	/2GGWvPzHZegXala+nAyyKKFXKLMT+G+Dmu7dEDSHEorGtnaYrGeh6NcWq3dpn6qY1c=
X-Gm-Gg: AZFdTZfESJ6lbZdtt0tOhqv3y2m0mUpjWk6cpYOIDoLrMpQX1hq8aG0kV3BERrRBPNM
	xgARcBKg9pZ/m728HYNudUudf39OSgItJpoz+gLThucMVe3QJMDzGyb/IspHVlSVbjsJ9x9w1Df
	9R5xT2xYhf66To4iDh4cvJ4vGocs4oFFTN5l5qr+tVOkjc9bJheUV0uGpQmhg3FzsUy5MbBNyLW
	jIhr8sH87gI8W2myouik4dh1zHLavJheJhjObE/dqGoB/vcz5GZZgzBK/yn/b/8XQJWRN1DT48C
	r2XdsUoOeguFMJv+oqiz85tTucrRhoWHzb3zlnle4jrUtERNygZe3NJ/4hPSfSj7L/Y2Fsay46f
	GpwRPDrBiQLUfz2znfM/lT2k3UDiHXio2nNsv51BHOOWZeIwPhizTtWtd/Y7Yjolzl4G69kRdik
	8xdAicjo169mVgf3EbyYo9R/gdz9i+KQJ0sOzW/VrqC+5O2a9Pcp4Hbnk6L6Yuw9yq0W6YmiHY9
	0xpBn3uEES7vLUWG/n8ulhn361Qo60KrU6Y0UC8yf/0owtFFX9kBaRdaoV+NB0gYrdpRnOnRebx
	9PNMfdTuXhFM3lRSVjavbu5qHkrDF6lJhSvA8dH9V5Z4Jkwf53kCxhFsbtnuH+oJKMTsEZudGSC
	RpoD55zZK84/LJ1dSA9a10AY=
X-Received: by 2002:adf:e19a:0:b0:4e2:157d:9ec with SMTP id ffacd0b85a97d-4ea7d9938b5mr5036801f8f.43.1797436063830;
        Wed, 16 Dec 2026 07:47:43 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6529341f8f.49.2026.12.16.07.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:43 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Wed, 16 Dec 2026 15:47:38 +0000
Subject: [PATCH v3 1/3] dt-bindings: power: mt8196-gpufreq: Add
 #thermal-sensor-cells
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-mtk-mfg-thermal-v3-1-46e033a34aa2@baylibre.com>
References: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
In-Reply-To: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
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
 Moudy Ho <moudy.ho@mediatek.com>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_074746_826597_5A4C9DC7 
X-CRM114-Status: GOOD (  10.09  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Acked-by: Conor Dooley <conor.dooley@microchip.com>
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



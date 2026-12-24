Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111D4606A31A
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 14:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kFKu6MsB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpX6v+xw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HE9Iu9eWiuL7a0ETlRZXvhaidLZLwYzgHoVqDb4bajs=; b=kFKu6MsB6S2RtL
	wlhbMdTWJlVkEBidEj/NkLelY62exJDC3sCm/8JwZ7ggRDHpoVi8cpkFwIrr83Gd6nk+A0HFOwe89
	4Y5oniFqm8xPjOdY9Y822/AZk17WyhCLUVR0lVGfBeMkuFFv2pBLrL1bl/zyYBh8wKS3VNJGtwA5v
	ApyxvLL6YRISICoxAeozJewzDM/Of+DbdbS7JLLN/JSCfevYTDiMJLQq6PRPHoBP8eyp4DAgoqPuR
	Rr42WrhpRpGI78i+TOkUvXjA0XEpxoVSUCXvkdSm/1f4+PofV004Uxo0IV0jla/jbSs2PnEsBhEoX
	KTvE5uhl6cTJCbtLE0DA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkGZ-0000000FJQw-38v4;
	Thu, 24 Dec 2026 14:58:03 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkGW-0000000FJPo-0oQX
	for linux-mediatek@lists.infradead.org;
	Thu, 24 Dec 2026 14:58:01 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso1364325a91.2
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 06:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124279; x=1798729079; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HE9Iu9eWiuL7a0ETlRZXvhaidLZLwYzgHoVqDb4bajs=;
        b=VpX6v+xwITTMskVFXV4MRut48PFu8r5DmljsjImMm+rmTqzjpcWp0zmttczw+UJQos
         1eN+KNSMehJCDxzxN4WYEOfrZo8mcvopNOFNm/+p0bL9vJ4LIN3ubBie+ZTIiN33hdzT
         ykpMwXneLcA0wT4aWGh/TtaKRYAFl/UdMDNDFqE0xhciCIDb7YKynrhe4+BleDHEBtAO
         Ywc1xHu0WcK4zEwHfSgJyTSfKLHLSJGzkiZHQlmT1CyqWhW/0LMZkiLpDj5qqf4aY7rZ
         FYylSc58bmHfExjxfZ6J6Eo+bjJvMtoVon5sEiHCe39w0IM+3mEogqkA616IVECFsL9u
         XYAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124279; x=1798729079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HE9Iu9eWiuL7a0ETlRZXvhaidLZLwYzgHoVqDb4bajs=;
        b=Jd32rxRD+5XnP1pj82k75Dp4BMk/2B47Z2yFReq1O0GbD8v+UWxOsWyj5Nu+aXVLn2
         tfU3U0b1HUloR0vWyaHlpYrK5aMI8spwp4xSOmfnF1xeMmTxKthsS0EhjKwWPxJ4BsLr
         YgEAdWrT6AsOqYAXuO+XhQL9qRC96hHUB8zgf9mu8999y71I/Z0WydzkD/iLljRkvDyK
         ykGslIRexUhhZ54iETWeDUlDQmM5AdeHLg7C5i5TgalyZeDkItYe6qQY0JtkeqsCA1qv
         sJxHiFkylJWJhGasziVXbyaC8SQQKPLf/LHTnpDJ7ib0bJrZmIdoIy1utc0wuPMcX4wz
         1nNQ==
X-Forwarded-Encrypted: i=1; AL+hErFk4eRGtNjrPM0BPdhLWtf8l8lXsiV+b5O6kNL1CsVdznLgeYObO4fOTB6fxevT4gA6nthQyG6Nlmz0CLnSsg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEMTahST/OeZXeKE8JFog3yg/xNrksR4D84ar8SEAkOReKlhW2P
	RnlDwAR4T4Fxs/MrwcD7az2Wf87IKneFmBUsJNlx4mZmpGRompZf2GER
X-Gm-Gg: AZFdTZdpCZWUeLC/ihQkiFxmJsjMgSv8VXmDYNKCCQyO6pbOSGj/CNJWCX5CyL0UxWL
	5l6vVlf1ij5+WDB+aHTA5IsDUsRMiyyH7iQtjUG3ht1VbStpTKUwI3gCI2LY+meZXNUR7jttOpD
	shOJj1plhPnlnEmRu4Uy24CnFwGMl9p3R1is73a/BKu3/gFERhUa0zfV+AUSnK9JEr8DeHTt4ST
	5y/DPRnKnr1LKDA2aH3IobB1gvxVsF55mKSExFTYEjhdSZfvNlLupJmJCW+mke2EFGM0s7P5ZTD
	UUM+dPp6jNVuR3C9csdqdKPmPFUqUTsHq35mqwWX3gOIS8St3uWdQG7wBstjbPV9MyWQ7ab4lOQ
	iti4RobCeho6lAxmtjZ6hS2V8Rj50RCTsVTUqRYIhpR4y7jluYTDBPgy2mB+PgM/sSgPXkULWm1
	ULYqDmYQXVaTq0cOaLNAU1W6+R54aNZmbPQGOhmLZm76d7PWpfGkocsf9y4aMNwZx7i8eM6F+1p
	vyKzkT/s2TrGb510jtJtKa7dGPWng+Pltw65Yg0vJUEGxUXPdjAb5DxmwfYxH5QryBrf2el3100
	ktSICavap0MuHmJbfZB2LSTGRPQFdXiC6TzkPBv15t6VXUkMwVqBCNgY5X9RcUzw2DRzK5rgm+Q
	bsl/ZUK3ykfYPo/lki8hqshbCsT1vOx5nAOnnpEmEgQe1EApSZGiIGsRDCjR/H1sY/2R3Imc=
X-Received: by 2002:a17:90b:3851:b0:3bb:884c:a563 with SMTP id 98e67ed59e1d1-3bbbaeb4882mr7697879a91.1.1798124279119;
        Thu, 24 Dec 2026 06:57:59 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm20644037a91.3.2026.12.24.06.57.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 06:57:58 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v3 1/2] dt-bindings: arm: mediatek: Add Google Tarkin
Date: Thu, 24 Dec 2026 20:27:44 +0530
Message-ID: <31a0a6a0840ee72855bf6fc915d4533f1eec4295.1798123859.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1798123859.git.sinha.aryan03@gmail.com>
References: <cover.1798123859.git.sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_065800_255017_630A78C2 
X-CRM114-Status: UNSURE (   8.65  )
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

Tarkin is an ASUS Chromebook (CM1405, CM1406) based on Google's MT8189
Skywalker platform.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index c9390d2a8..7050b97d4 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -391,6 +391,10 @@ properties:
           - enum:
               - mediatek,mt8188-evb
           - const: mediatek,mt8188
+      - description: Google Tarkin (ASUS Chromebook CM1405, CM1406)
+        items:
+          - const: google,tarkin
+          - const: mediatek,mt8189
       - description: Google Hayato
         items:
           - const: google,hayato-rev1
-- 
2.46.0



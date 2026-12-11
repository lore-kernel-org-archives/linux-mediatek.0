Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9A3606A685
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 13:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wYKva1K0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erGeCjpJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yDAhre9PploLl13u75L9lAIJpMeXDhqkQYWkgzVEUto=; b=wYKva1K0+lmHwJ
	VE+Ke2i/FN3N4Y+2Lt8aPwjNAi4QWLae+TTZXOO77+nvh1JspHtO5uYkH0BsHd6RldEg+u0zAVcGC
	iMK5FodlgHFZZj6CuYGCqe/UdlcV1jqx0ZKOrl7ct5joGDeqTlnqfOnBcM6bSx96GnsZl5dAX1vs9
	T1QgIyzlcLKd4myG4s6p/NrmMBNn3P1YUP94jDqekTeJvVp2qNOt1NWzETohDghlq6owgYHh0G6hn
	qQtPVvtwgYEyixBzsRXX5f9MP3IEQdWvoGhTCKZ8pJgmHHHyqjzv9651QI7K8YAgKfCToLTml3Ain
	7jKk2/0VNRsDXbADSxUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0pe-00000000p57-1fBD;
	Fri, 11 Dec 2026 13:38:42 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0pb-00000000p3t-1qGB
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 13:38:40 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so682281a91.3
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 05:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996318; x=1797601118; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDAhre9PploLl13u75L9lAIJpMeXDhqkQYWkgzVEUto=;
        b=erGeCjpJLXZ3smIFVjsjpNjfjOEh6zWnPm0DEOU97vpE+UMS0TUNzSYGJEh23Jvrsq
         41DRUJRaeL6AUmgKn7ob2oFfgfCFHHT8pIuKX9BFw/PSsB9D3iwf7Mf2WvEVEC6HLNyz
         WzPp+zEXgK60exckxqaTxnX07uB+8rlJLQZ3UgpLDzpQaIB3TrLU1DowYiF0Z12srFM7
         uV4nBT1B0ofzDsLeBadABVRH7dfS0bF8CZweGKQoVxwSOa6AbdOut0hshDtcE1f6e9p/
         17omNaeLHekykz0+Hr8fWlFl4oVa/XtnoykFUJD1ZVxe8dGTBeMOen9sXMfbOk0kItu6
         Snyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996318; x=1797601118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDAhre9PploLl13u75L9lAIJpMeXDhqkQYWkgzVEUto=;
        b=0aDIw0flO6PtsCi1HYd4Vr4TbpfMUcufzfgZ71uxomKKVShP6mPfJwBDYvJnmP/5gS
         cHrj20x79NbDExSfRbAy8ddogClRGYCrGrpqDP2Eh8y/Ac0W0FDWtw+fpeNRMfTOmK0/
         eh4NgLfCRHckZ1DTDNvMjTIWroQAGiF+jCb3C79pswtgNw4XXdNDe1WYITJMKpftlPYp
         ltn/8vEpnFZ9pQNmbk/VZkaPJffgEtPDk09UFJ1Uh7Ovvh7wGgCsYdGGf4roR370fNcL
         +GVdDYlS1yFe+Ttg+ib++/sA76cVXTDMecGwm8A7NonZNNi1yIk8cXtpjfB6WZWQMhJa
         MqjA==
X-Forwarded-Encrypted: i=1; AL+hErGpkCOryv/ybG7YYx+ycL2T+Rem+nL9Up1QHiksdgZXaBy2g8eeMQNw5ARbOhQHBKv7LqwVp2LDwPwTcg9ArQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFI1jARbmvtmESDQX2kXSnPLZJe4wnhh6Q9kN1LzqgFnnTQmOLK
	0TeO46n08+UdJORFkxURZ/jhN5U+G72oGbxlngIqc8J2usLbKtkQFmcq
X-Gm-Gg: AZFdTZdgza47413LHsABRWDK4qv0p4RDUX9CwUg9l5mZEX5DZ+ZL1fIseE9baDOLr2/
	shbLRZvO5aEOyz1E6DcThVtCZHgJ0IFc4G0Pow/8gu4HS/gbDk2981hI00rXIsOCKyRQWe1t8nC
	xJ+yyBLSOgvJOjzUwM0XZsHJCg0gxVpDSp5eE1eN2yq90fo6YP/roOKFSPzoyM76YP9RIPzZAJt
	7roujRBiPpti3qoVngMh7mto6LksCyMia/WW3+Q1hVPhhUFadjx9kT/0O5+Vm117dYQuXxFCcpz
	vst1ekNXH1Z3RXmVzldFoO/2J+p5HqQp3RFAQOQJBMCzSkuJngmSpTpuP+Qdz5JpGVzfypVD9CL
	AQGdFbllXLacE9sEoMvdD+xDIiiXyIt/DuSsMx+zVnhhswq3mqsrsQR/g5Oszz6ggZH7QclACLp
	oIaC5WpwkxlOjXTRUoCquLa+ekaP1vWk72Gagn6jr0Bnt7TiEVeYB52niUFxe5MyA1aMq/I9H28
	0UfYO0dMFpdFWtHUS3/z/eS6jIdxn82OZuLHfSbMf2fHyhcXpQmdW0udKmmnRMjR0JHQV2CtK3s
	8WFnSzvpfhfgPeMSFJtRK49ttBfEbXhl9jyHamydqJD0gpCn2j+6eBOMAWlO7odfNecwoSKfUtS
	d0Fl/LBZrvHz5eNvcRdHq2GSdnwey
X-Received: by 2002:a17:90b:270e:b0:3b4:fd89:5f54 with SMTP id 98e67ed59e1d1-3b8ba811a64mr2301947a91.44.1796996318584;
        Fri, 11 Dec 2026 05:38:38 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1684170a12.27.2026.12.11.05.38.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:38:38 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: arm: mediatek: Add Google Tarkin
Date: Fri, 11 Dec 2026 19:07:41 +0530
Message-ID: <20261211133756.18950-2-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261211133756.18950-1-sinha.aryan03@gmail.com>
References: <20261211133756.18950-1-sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_053839_485253_F3635EFD 
X-CRM114-Status: UNSURE (   8.55  )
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

Asus Tarkin is chromebook based on google skywalker platform (mt8189), model no. CM1405/1406

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 5a4779d9b..700dc4293 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -390,6 +390,10 @@ properties:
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



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F93606A31D
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 13:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QoRh/2cM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxKZUt08
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=; b=QoRh/2cMTl3dhX
	f733q9LT1ArAHRVDmNvOFtwhrwELYqv333C0vc7vwfWgArk+JPq2oI09+vIx6CvQmUAhAvik2XUv3
	NyJER4vTHIr6j9fZFrgT++o6DsVG6PN4vCX91d7VWlsljfGR5W6OHu57KKvvSmrFGYTFftPxGAl0t
	KtjqJMKs1bucKR5mJNkzivhqlhZnpq1BAMmRjGtEKo251vtcjmIxFNaCoKEfhwftALHb/usgoLGn6
	NbKfK+NZQgvEBsPBduQ+McLP2WCmWxW1D7KT/P6U5Jay39gVs/ybgBaqLBB0zPHsqNnoHJliPz9+7
	dr8oaWQhETE00tRmmpgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0pv-00000000pHB-1BZI;
	Fri, 11 Dec 2026 13:38:59 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0pr-00000000pDm-2QRZ
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 13:38:58 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso242709a12.3
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 05:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996335; x=1797601135; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=;
        b=FxKZUt08CwmFiVNGwzYgQI6z4R6+e5wh7h/Yum6WAKJ33UE4qlNKmiebzeqXnNMWAd
         E614ZPg3HbMmRUeD/1sO56NOqG6WwfIcFdoGxJczmt3/Ttp2o6mFFWrNE5UsweNreh51
         Bv2AoHxt+6JwyuwaTZNQhlkUv4ucAKcktsvxUFWPSKRXPx0dYKCU/pSSOIL2hRUswrnr
         d+WyuY9CrkuX3L2XAcMtGDK2nfqtTDlCL3sMYaxmND9qKh04waRn+t5t56ennmbeH/HN
         iSaH63Sfrtl9Dtsm4tecrIC0BnLMxM9KL4ZCr+3CBX3DSxI/InAm4flXC8+VJnNv9ch2
         VniA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996335; x=1797601135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=;
        b=FVAQ/CjABRweMYSuboe3nw6VTyuD3Pe/nQeAmqiX5vCIDPXEPkojWyELoWQKxURlEn
         Pz3IoHbYK8BRzhOFYDBpRFy2TT9L8WewjWJWHGLv0tGu/yaswuscqIQgFjHevzLV6+ZU
         ZZaIFEXOXZI/FZLpOkk1qsFsT+3yAJHpOQp5a260+e/7BApMtA5Qg4JRczbyrTnstruk
         2n9Dr1YoyCq2YY3LTVA2C6itEukIrMUu5ZhfWp9jRYcseaoEi8yPWRJGBOjovCGJXe9Y
         BIrFsOlV5aiYy43vqRucgfS5PjBa6qJr/i1R9WDBZPiy6Q+ywxBlzxqUW6yvLHXPaXPt
         t/UA==
X-Forwarded-Encrypted: i=1; AL+hErEDUJKSvZYfcJrSNvB2TQKgoJCwJGB1V9qo3HTZXysSqa6py0ezRbRlGoDHiotT9B98/sJbbTJb7xbNsnIqYQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+ZuvZoAS2qZHSd0/+N2gw2hjPSAsngBUwDIFzk+MEp4TdAhNxl
	sJTr1oQhXDx50b16chItuQv0AuHnCSJ34VcA9j0zxbZZr8XVUhfb/AmG
X-Gm-Gg: AZFdTZcJGZGB1CYNcmRsZntZmGZ4KtOh9rITIR0ZnkanxooyR5ozYV8s9Dtp/0tgvqm
	iXrGYQRYVnmKKcArwS+agxAiTZcJN5eBTJndxPcwIYQNN2B53Km5lRjn8B8AftYYtU0uDPGJtaB
	gMR43pJZ2S04sB+fOJMdAlBEkkGu6JloOdB89hlwsMOoju+R5Ffz5jHyBWj40eAr/+Og1HKQKyJ
	hpPIfu66W5AA6OAj8m5J2fGvMbEm1bZQbaZhTby2xJO1/UfqHOk9zU+bC62yrQSR+L+hh9RR5sA
	TJ3O6/cX/sSR3yjTdJIS/Tzl84e/7s7NPf5Ah3HXATMKaVOzYZvnWV/9fHcIhreP45KeOr0bd3w
	eex2hE9ZG5+xveK2jLUtBpXGarMIEEMERIDOaQ7xitBazHSOci4A+OTQ16rQunpD3pDgrexI90d
	Dxsqeju08IIVRVbgZH6sJ/I2iacvkb8CfKSlj3FFoeBHqp2PHApWqRKJKx5EBZVnkU83VNlhTDj
	M8WKG3vwOsQ5dq6dW2kbjCfdon09TAOfi5AItqsarCD9UWPWuveCKZFvEoN7i8wAsPlKvasMshS
	SYdKnb4+sDuGEELe3ytY8yEmYOQwoegIMHuQrscPo6pHuGc++PIxy9xjsqQ/P7LwCVHykp/ECWs
	HoRJG94/bcNviswNelCgyZSOTbcZ/t0Gir9rPOi93FrjtVv/b5w==
X-Received: by 2002:a05:6a20:7d9f:b0:3d3:adbf:7781 with SMTP id adf61e73a8af0-41f31272710mr2946246637.22.1796996334663;
        Fri, 11 Dec 2026 05:38:54 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1684170a12.27.2026.12.11.05.38.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:38:54 -0800 (PST)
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
Subject: [PATCH v2 3/3] platform/chrome: of_hw_prober: Support trackpad probing on Tarkin
Date: Fri, 11 Dec 2026 19:07:43 +0530
Message-ID: <20261211133756.18950-4-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261211133756.18950-1-sinha.aryan03@gmail.com>
References: <20261211133756.18950-1-sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_053856_451144_0557006F 
X-CRM114-Status: GOOD (  10.04  )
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

Tarkin ships with either a Pixart or an Elan trackpad on the same bus.
Both are always powered and expose no reset or enable line, so the dumb
prober can pick whichever one answers, as it does on the Corsola boards.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/platform/chrome/chromeos_of_hw_prober.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/chrome/chromeos_of_hw_prober.c b/drivers/platform/chrome/chromeos_of_hw_prober.c
index 54d894161..215fa9adc 100644
--- a/drivers/platform/chrome/chromeos_of_hw_prober.c
+++ b/drivers/platform/chrome/chromeos_of_hw_prober.c
@@ -111,6 +111,10 @@ static const struct hw_prober_entry hw_prober_platforms[] = {
 		.compatible = "google,steelix",
 		.prober = chromeos_i2c_component_prober,
 		.data = &chromeos_i2c_probe_dumb_trackpad,
+	}, {
+		.compatible = "google,tarkin",
+		.prober = chromeos_i2c_component_prober,
+		.data = &chromeos_i2c_probe_dumb_trackpad,
 	}, {
 		.compatible = "google,voltorb",
 		.prober = chromeos_i2c_component_prober,
-- 
2.46.0



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8449A606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 01:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mxsXUCCq;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iOUT9UT1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=; b=mxsXUCCqgK7mw7
	QmxL91S8YfR6Mp9a+P8O8P67AgscpKqQxOGMI6+Q50UV3YWzniKMxTQbPrkOVjZloCPBeiKOv3EiD
	Tgt7Zl56vdh6WG068f9+XhNojoSNJlM6mQZwO4UdT5VdTCLFkpw/VRtE9DZOmEtc6wkI5vkH620J0
	9Cp+B5tlsROMZx2qF4di6B4aiMLo0TssGEUQUE2LF+Rtkv8W7YkQVSAaW/1ie4hd4cfkSqgt4YBtY
	fM3OK10I4Cq/rDnKB9NBu0GtoU7XZUEB+dfLtK5JEs1dOv8oW2IndAJ/6Etlr21PWZc4+8xORpWdJ
	IYsk1f4XbFvdPeVIta1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsl-00000004Myl-07CD;
	Mon, 07 Dec 2026 01:51:11 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsY-00000004MlI-37Br
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 01:51:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608257;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
	b=iOUT9UT1+zouUjmNIvX7BFtFJW2IJJcWhjzvCjG6twsJKixhgq1DFz6zSFGCsOkzogN4SP
	jd630dCSIxBY4pz/8tzUVvOB1UEAqTI55F39y5sSNyJX24IxKtOVFiGgG9XjY9XolHjxoh
	q6MtcnVOy2kYXSeELpaW9wiNkAhvBPk=
X-MC-Rep: binary re single
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-30-nivTdHTPM9O28oqxjpG6yg-1; Mon, 7 Dec 2026 01:50:56 +0000
X-MC-Unique: nivTdHTPM9O28oqxjpG6yg-1
X-Mimecast-MFC-AGG-ID: nivTdHTPM9O28oqxjpG6yg_1796608256
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921e4a71d6cso51678906d6.2
        for <linux-mediatek@lists.infradead.org>; Sun, 06 Dec 2026 17:50:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608256; x=1797213056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
        b=XsGmmpQJ+LriVblFEkRqRKaYEiFp1VN9tkMJRv/ZO7m53d/2SWKdAy19KZ3wJP5H4P
         BbDTYgQ2GffbxxgVEgtMsgf+aa+vCB9uD4jVVgL3//5EEgJ7y+eZSmC4RQr0CywTUqAn
         lNl7Jj9FxpmjmFOr6u0pO1tRLhKvAEqGuoa0AVaTK8knnAsrurV85dkMi/MwJNqFxtnj
         cPyk8tLnZBxOdL5FO3bBqt2YbYFMTI3G2PUIfbHw6HxEIZwD2cQzVtfs1GP+ouge5snm
         e5g/9jt0kXQv2f1GpJd/7xs8XIcAK21Pkot/pCPix5oqcayTdaDKU4RAMRo3d08o9Uvc
         GhXQ==
X-Forwarded-Encrypted: i=1; AL+hErEkCE+asoUt1Ujx7M+wtcmlr5HsTvT/UAmP89Led4OPj8y8R3AjC38JZWJu72YprqWzvk9rb3KKWkx4icK5qg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/oOLiXtbHGqfpbmJgAHlKAdJJ8+gAxDO5BH/Dp9Nxf7Hq68rqi
	hQ843GCjMMBbvacsFcu1fE/f52gIA5rMSfD6BufrRBHgNYZzQ7kvqfj8xtKxC4YE6DoVLgXVZGG
	DiwfOlm4LWtWMy0XoL430nUIKRCwkFfCkiovRa6P9ozSnpbQP8SACZu9LYDCG2is8GJog1uIv9A
	==
X-Gm-Gg: AZFdTZfGn+OKK8HZH4Xil+CZgXSUCoSK2BsDOikN8PSZjzvcIm1LHT20vLhH5yLaGC6
	bO6lh1Y3LAO2YXuyvQArKVcQd7NAVL5LwL4oBnrdySkzjLDXgKaVq3wfzldi+u1yOPxaJC2fUac
	w8BO5XT1HwRWP8v0NlWSg0WqaoIG9tWWdIXIkHq2dq21QwlyyL8NYLYkystAhbmOYo5Z5mqQqBi
	ll8BHxwspqCrUmfve0o37IUDdCuy2y1UOv1+9fXAKseBJGJ+PCmKXfP3NQ46g7p0h2XY43SF52G
	EJu58oTB0mnjNKp9bCj2koypSFCoE70y4tp4GnFIKXvQu3pg8qQZP6HCxSqMQAerhWsxZ7VnAt8
	aLAN++0SE7K/kjRZPqgA0+vFBf7Y+I/M2p7eghktnau7bEk/jP23qlUKJkwH3Y1oGT4l/BSdChW
	OWL4zG1rgnXAEB/aWEc9aeczUqKZaxe5POarPSbf8jJpYNufvGJRe+yL07
X-Received: by 2002:a05:620a:272a:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a82676d15mr1277873785a.11.1796608255655;
        Sun, 06 Dec 2026 17:50:55 -0800 (PST)
X-Received: by 2002:a05:620a:272a:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a82676d15mr1277871285a.11.1796608255060;
        Sun, 06 Dec 2026 17:50:55 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:54 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:41 -0500
Subject: [PATCH v4 8/9] interconnect: configure all providers to use
 dev_shared_sync_state()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-8-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1245; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=S31xnCOz9xauZ3M+xN4gwMnEe3rDF7yPNUYA47ZAChU=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBG6E7lqzJax8+9aJG39x65UcOSYntnTlwalnbyx8n
 6CbzMsg1VHKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBE5i1lZJjZsudh67SN1RzL
 E2SPHY40/LqOv9qKcZr4/+j0FfrhD3oZGRb0OzL0XEmb6ba9V7nRyGH+fOd9G1a9kA8w1nadxdz
 PxAYA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: GUOuiQZMGNo_gxso-lD0D0-dK-7VOYYpOEF2FNo0HYU_1796608256
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_175059_340328_9802CA0B 
X-CRM114-Status: GOOD (  10.34  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Set in the core interconnect framework a sync_state callback of
dev_shared_sync_state(), which is used instead of icc_sync_state() since
a single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/interconnect/core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 88b9f5552587..ac719026edc9 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -1203,6 +1203,10 @@ int icc_provider_register(struct icc_provider *provider)
 	list_add_tail(&provider->provider_list, &icc_providers);
 	mutex_unlock(&icc_lock);
 
+	if (dev_set_drv_sync_state(provider->dev, dev_shared_sync_state))
+		dev_dbg(provider->dev,
+			"already has a sync_state callback; it must call icc_sync_state()\n");
+
 	dev_dbg(provider->dev, "interconnect provider registered\n");
 
 	return 0;

-- 
2.56.1



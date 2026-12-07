Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496CD606A685
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 01:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jjok0kpI;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N7pSPlWr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=; b=Jjok0kpITrJZ+X
	PstEqEcL7YMO2jFSA2uOpO9peF15O5m1gZCvfBb0CegM4nHvpgtCR8ixQsG5Bkvz5ES1suV2Klcee
	Rz9K4R823WHvw1K6kMdBi65HmiSodG2PFituspMTyc828BFPvaUnKHuWCM2RmMhtI/JWmpdVlyV4Y
	wJ059VyipaZMXbF+/32NrXDybVCe2iaD1g7ChbjfENhpyGb8TmtNySVB1oqPTP/6+j07NBoawhSqO
	8NhSwgH86HQF2pfMGd16gLxC79b9XfiPiRYcyMIiGSBZcCVB/k+0HaA+rmsqIABzJYxsNjGRJij1h
	NJU734z/dJOLHXMCQQKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsa-00000004MpD-3qMN;
	Mon, 07 Dec 2026 01:51:00 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsV-00000004MhK-0sF7
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 01:50:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
	b=N7pSPlWriTnGCdWsNgDOuttDTejzMMof5PC5sp7mAuved9vVY28uoBURL3LoIhrLSJUnhw
	fCZLJVNYX+/FPQwCM4k7bem0EWAHsDo6VtSs4gupSNphil4G6G2t6JjUyiay/Ue4SG37Qo
	xzoSdpVCYiFIRM7VuE2F6q7P4NDm+D4=
X-MC-Rep: binary re single
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-620-RNpB8lNJNVeiyeaE0vE0ow-1; Mon, 7 Dec 2026 01:50:52 +0000
X-MC-Unique: RNpB8lNJNVeiyeaE0vE0ow-1
X-Mimecast-MFC-AGG-ID: RNpB8lNJNVeiyeaE0vE0ow_1796608252
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f37c94ceeso690572385a.1
        for <linux-mediatek@lists.infradead.org>; Sun, 06 Dec 2026 17:50:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608252; x=1797213052;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
        b=DjjZw8I0jkGFkNZ1F0RW21aFbVEjFVYGOZJZyTX43Gv+rDHN9QvAmRxANTreYU4/X0
         IGuEdHC2A2K2Z9KRAXXqSQ4lSGdSaXGFljesL8dvuV7yyHnDxDnxPJsqALN+GAn1IVY3
         ncq7SAHHucxDAq0AruB/x2QDLzM2N3yDahXslHW2YqCDLsS8AunA9HXsUB4UQprZJPJQ
         P5t1mXgEXgMzhTUm9vCKEIRrTFkfbpaPdAufIllSJuleQxtFRq9Y2SE5Qo4BgNm7mM0O
         Hen8el8hQx4imxK1FjajpJvi4aBssTzKVLSFrPEA6/bs4cbbwYd1NoT+32izHWIU8pV1
         JfSw==
X-Forwarded-Encrypted: i=1; AL+hErGISf5b8HWRp2dDEt4ceK25g1Y/+wUbr7Q2skCONzsaHyRfAgqQemQjkUfZwUNTRr5H6CXaT4JDqZXq5w064A==@lists.infradead.org
X-Gm-Message-State: APuU4Z/a9UVlYKn2CA2GGvAa3angVd4c/LVbdUT0UBuNvJsIrkQiW1Yk
	RbiebrJmgZqx5zMqG38zbv/b+dVWS/rc/9bX+huVHzVl9++X2ht+nRhf6K+S/W2jpNY/g3i2+l3
	p6G5gSznADdA2Ef8DgaH61f3uX13fvCJUjEvRG4bHA4CEjrbJgLcMJkxExkeBp+U0WcMdIus7Gg
	==
X-Gm-Gg: AZFdTZcsjcL9TuPn+bJo55+TzS3GDTOfO4fidtJoG/Q8hkkwmz72VJueYhXIHGl66Pk
	qWPxODA+rKHL8bDGBNAs0QQMb5wmdiIqnNaUZbhqmHI+O7U2m/lhzU9J/013ucCdNSrxHJ8ZpLP
	8tOGWvxGnXowlRcx0glG/8O2wV9i3/ue1XV1qgbHnuuM4HzLzeBMDaWOnBi9XvpYQ90oi5AR+he
	WwLJ1QsFbo/+oojSVa8Z/7+C8Jfo5Z1/3PFfk36LLA6+FGU6QsIJ8qyna+gXn+Oxn/kSjiE038T
	QpxOEXWnDxHw51iwarD7K+cM9m92StexFOORaPltz/WZNQBfUUtkyk293Gg+ZDcOAfcLSCUaFMP
	rMhLH+epcxz3kIccN4Y8iHflYb/KrZBegU1kKN94tba0oWLwwDUKBLeaBgtaTKdpYusqPK+GTlt
	f0zF/Rq5/rBCJqPlh3b2QlMK2PSgTFlFR1k93TeKD3qdjogjFRPvlbjEDa
X-Received: by 2002:a05:620a:4515:b0:93c:290e:9e9c with SMTP id af79cd13be357-94a722b43cbmr1801602485a.16.1796608252102;
        Sun, 06 Dec 2026 17:50:52 -0800 (PST)
X-Received: by 2002:a05:620a:4515:b0:93c:290e:9e9c with SMTP id af79cd13be357-94a722b43cbmr1801597685a.16.1796608251634;
        Sun, 06 Dec 2026 17:50:51 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:51 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:40 -0500
Subject: [PATCH v4 7/9] pmdomain: core: use dev_shared_sync_state instead
 of genpd_sync_state
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1510; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=uzMHl5MZyKtxr8gPOgJr2tVyJj0W4Jbqx/CGS2v45oA=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK7/ufFkmQZzsfiibaWbGtV3WG6u/37k9ayZq24cP
 8qV+fZ6eEcpC4MYF4OsmCLLklyjgojUVbb37miywMxhZQIZwsDFKQATKfZgZHjXsvTvBwFTTXtj
 vVmzbd5GeS18cPGT86efVYr9S1iv8QYwMsya5XZ9NfPbhP+fHRoYZ7HVTzynnHhGPe9dBec9P/a
 lkVwA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: IR4XpXhFTxQhx8wJoa07IC7PbEgrFLQ75ZJwJ_-Zm5Y_1796608252
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_175055_487479_872E8D73 
X-CRM114-Status: GOOD (  11.87  )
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

Set in the core pmdomain framework a sync_state callback of
dev_shared_sync_state() instead of genpd_sync_state() for all pmdomain
drivers once all consumers of that device have probed.

dev_shared_sync_state() is used instead of genpd_sync_state() since a
single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/pmdomain/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index fb40827895df..737ee89f849b 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2816,7 +2816,7 @@ int of_genpd_add_provider_simple(struct device_node *np,
 		genpd->sync_state = GENPD_SYNC_STATE_SIMPLE;
 		device_set_node(&genpd->dev, fwnode);
 	} else {
-		dev_set_drv_sync_state(dev, genpd_sync_state);
+		dev_set_drv_sync_state(dev, dev_shared_sync_state);
 	}
 
 	put_device(dev);
@@ -2890,7 +2890,7 @@ int of_genpd_add_provider_onecell(struct device_node *np,
 	if (!dev)
 		sync_state = true;
 	else
-		dev_set_drv_sync_state(dev, genpd_sync_state);
+		dev_set_drv_sync_state(dev, dev_shared_sync_state);
 
 	put_device(dev);
 

-- 
2.56.1



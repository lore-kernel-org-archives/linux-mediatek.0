Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2634606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 01:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q9UYQLbo;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LVXx3qOz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EE9g35WdkHKDWrClE529saz0tLcYrahLxoXujpS5Ero=; b=Q9UYQLboU4rJ5q
	i3u7P+L2pS/vwMpf5OdM2p/0nnb8STTEjYBhD5JzIMcxuEoUmDz09nHgTpPd0M5Hue2YmAejeJF4d
	9fe5+yYMSZTDkExcuUkypatlGPBxlGk8pZF9kl87dG6HpT/vGaW8k1gWAUCFeacdlfPwYqakdx9X2
	hc1r8FfylWmH5GrW6P/vaWHRgkCYI/RBOw5n2ADEd9rYMFToS00rmLvEbl8NyVXMvbY5w+jCwCNAW
	J24K2RVdl+03P+tAK5/et7S07m5L3XsYh1A0C0b/VwtcGNh+8I8ut42Q9U7jUY797JSQsBOKG14PS
	R8PPxtA3ASEyRwAL79sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsO-00000004MY2-1jJY;
	Mon, 07 Dec 2026 01:50:48 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsL-00000004MTl-2Q58
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 01:50:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608244;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EE9g35WdkHKDWrClE529saz0tLcYrahLxoXujpS5Ero=;
	b=LVXx3qOzDARACrfn2omyuPKjzNtZxNtTHKzuis2Wa6eUsNiL5d6W3Dh0lG19z/VCi+GU3X
	FqXIvPqHks+6zM0kg8mDPjmRyQYJRxyDui1inOdQJG+lVZjPcEU5pL/FBPF6YHSulivJS8
	edzwgLSaLb3ejuhMOgdV/8rOxcpTWsc=
X-MC-Rep: binary re single
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-622-Uf4czm4LNRyfwzl0mom_Uw-1; Mon, 7 Dec 2026 01:50:42 +0000
X-MC-Unique: Uf4czm4LNRyfwzl0mom_Uw-1
X-Mimecast-MFC-AGG-ID: Uf4czm4LNRyfwzl0mom_Uw_1796608242
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949dc497896so292975185a.0
        for <linux-mediatek@lists.infradead.org>; Sun, 06 Dec 2026 17:50:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608242; x=1797213042;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EE9g35WdkHKDWrClE529saz0tLcYrahLxoXujpS5Ero=;
        b=XD4GIz1oKtcGHbETs4MnZx+MKRS+PHr96LF8m11fSFlyXY0EwUKBQs8Siwb3TBBRP2
         SfhrH8jbfBZlzMX3zPJ8sJMJjGnBprPzoMBLj9CYmT4YHLjcRKCkPB0l02zGY3OMb/2h
         DZtyCWgB1HLDMXQDOZWrcr+6RUIVhkps6BK19grHMXW+TIbdtEawVvdE9dzE4DEhypGi
         0xUTQqRRVg9dtkytp4LZS4gp/o7VzRbUMJ//3OTYMJFsQ7boGuYeobr+lSiqekhpLBn6
         tUA5JWlg49K0RWQ2BL5qsMO8n7zhuQ1C01HLC6IKsegZ6qHts5eraCsBY5SQW1oW3rsb
         zMZQ==
X-Forwarded-Encrypted: i=1; AL+hErHgD2yvjYVIfIRU2E8jXvTSKwpDXS6Jth6HDxPbrOzF1/9D8Hub18C7taYdMxQBmpIcgiFm7OxEbxOzFdElkw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9J5Z4omUgeVeL1AAqR812JPrP1qJ+lyP93BDD5g7amVUpnxBqh
	ikSh6wYQ7NjRSb4jARSIz9dZ58BRgOXXKFfyJHOUFYMUcyNbjn1TBhWcXIIPTAdV2NZp8E45HPh
	jz7T8m1hoSorF3A+d7ejfpHTMTqtConwL6ZmmlgA+kaI6BW21tK19w4DPAHLHGU6/Ccs/YsAktg
	==
X-Gm-Gg: AZFdTZcttWQmYHC1K/7gLDD8DFVpmY9vwf+I3lMpx+TAIeLcrospAHx8NrSRX2nAr7T
	h34OXHRusoDmWX3niVgc+WslLtslrFNjI7cVefmE+2Vf17zEHhXuGf17vAKwyRTdpBz19XdbfRt
	eoJMFKbfXYP0V526SoPXbn/CW7vlGhcw2a+dftzjZwdD35B0yM4JDjpqfzVPDuQsFf0G+9jmDX9
	q/cVS+Jp2DMyDnMxyhB03oSQOcNdguVLZsOREGbiEejNODV42eYXLFm7CaRT1S6Ed/AdgQN/jsV
	dy0SB5r4pvY5DUWzPb8YPeKgSeUOAmg7CL9XIinQBnXUNAdIN2GnUFZt3DfoY9bWgFAcW/Fs1NR
	8QV77V4RcK1z2gLSoDw09VKJ13VKJx2nxcuALWWj4YlgLU0bW+qOtWNY0Ut2XWVNAG0yLYNa35v
	T18XokDlCdJr5/qWpIBd/PWAdcThJ+IgxB7eCA7koxLHKZZNkTqSf4IjXA
X-Received: by 2002:a05:620a:448a:b0:94a:a94:44f7 with SMTP id af79cd13be357-94a827926c2mr1386385485a.20.1796608242020;
        Sun, 06 Dec 2026 17:50:42 -0800 (PST)
X-Received: by 2002:a05:620a:448a:b0:94a:a94:44f7 with SMTP id af79cd13be357-94a827926c2mr1386381985a.20.1796608241497;
        Sun, 06 Dec 2026 17:50:41 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:40 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:37 -0500
Subject: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3428; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=xrWBZXfoyjbD1oK5y04fQonlH6Uh78aUN4QC68b3dhk=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK5+vZAXJN/51VezWWLvCb+QAzHal+59snQ/wNSvx
 Phze7loRykLgxgXg6yYIsuSXKOCiNRVtvfuaLLAzGFlAhnCwMUpABNJYWZk2NBcse4sX2mayqoj
 FRtihQ2k70tIel6w22Wrs3dr8oGaSEaGza/TVu/aycj0guPouwOv9Y3fOnGuFyy4FLgp6TUTl7s
 cBwA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: qH64ntOv_KUZHojTaJsmSseIviGvmnTsUPcP2nHzog4_1796608242
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_175045_990000_91E06B4F 
X-CRM114-Status: GOOD (  12.55  )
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

A single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core
only allows a single sync_state callback per device. At the 2026 Linux
Plumbers Conference in Prague, the discussion settled on rather than
having each framework install its own (mutually exclusive) callback,
the clk, icc and genpd subsystems all install this one shared callback.
Because they install the same function pointer, there is no collision,
and every relevant framework gets a chance to run its sync_state
handling once all consumers of dev have probed.

Link: https://lpc.events/event/20/contributions/2504/
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
 include/linux/device.h |  2 ++
 2 files changed, 32 insertions(+)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index cbe05197d4a0..3d35becbc076 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -11,12 +11,14 @@
 #include <linux/acpi.h>
 #include <linux/blkdev.h>
 #include <linux/cleanup.h>
+#include <linux/clk.h>
 #include <linux/cpufreq.h>
 #include <linux/device.h>
 #include <linux/dma-map-ops.h> /* for dma_default_coherent */
 #include <linux/err.h>
 #include <linux/fwnode.h>
 #include <linux/init.h>
+#include <linux/interconnect-provider.h>
 #include <linux/kdev_t.h>
 #include <linux/kstrtox.h>
 #include <linux/module.h>
@@ -25,6 +27,7 @@
 #include <linux/notifier.h>
 #include <linux/of.h>
 #include <linux/of_device.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 #include <linux/sched/mm.h>
 #include <linux/sched/signal.h>
@@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(device_initialize);
 
+/**
+ * dev_shared_sync_state - shared sync_state callback for multi-resource devices
+ * @dev: device whose consumers have all probed
+ *
+ * A single device node can be a provider for several kinds of resources at
+ * once (clocks, interconnects, power domains, ...), but the driver core only
+ * allows a single sync_state callback per device.  Rather than have each
+ * framework install its own (mutually exclusive) callback, the clk, icc and
+ * genpd subsystems all install this one shared callback via
+ * dev_set_drv_sync_state().  Because they install the same function pointer,
+ * there is no collision, and every relevant framework gets a chance to run its
+ * sync_state handling once all consumers of @dev have probed.
+ */
+void dev_shared_sync_state(struct device *dev)
+{
+#if IS_ENABLED(CONFIG_COMMON_CLK)
+	clk_sync_state(dev);
+#endif
+#if IS_ENABLED(CONFIG_INTERCONNECT)
+	icc_sync_state(dev);
+#endif
+#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)
+	genpd_sync_state(dev);
+#endif
+}
+EXPORT_SYMBOL_GPL(dev_shared_sync_state);
+
 struct kobject *virtual_device_parent(void)
 {
 	static struct kobject *virtual_dir = NULL;
diff --git a/include/linux/device.h b/include/linux/device.h
index 429e39f647cf..6303c99763ba 100644
--- a/include/linux/device.h
+++ b/include/linux/device.h
@@ -1145,6 +1145,8 @@ static inline int dev_set_drv_sync_state(struct device *dev,
 	return 0;
 }
 
+void dev_shared_sync_state(struct device *dev);
+
 static inline void dev_set_removable(struct device *dev,
 				     enum device_removable removable)
 {

-- 
2.56.1



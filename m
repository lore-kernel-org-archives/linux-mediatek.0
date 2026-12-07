Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231DD606A33B
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 01:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0V7YP+c3;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YtkhXQOp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zoE7cPqa5a0Z8Hbhh4eg3zK9hCOwz6Etue3NaKZ32Pc=; b=0V7YP+c332prtq
	lK2aWPe7T0K3s+SLCLlV5uMJDJUVIKsYS7ivZpVt2NR5UZwgw1J7Jw1wErtYqgThhtUXXev9383rR
	FB9ZULwlq2yqqBDbskxRsx2KpaR+gG86jjWV7WoFMDvoRpYCr9414x+0N5ZmZIMxGsz1OltGifNQO
	zhoX4qrMF+J53kwYqe37+NbJTPujGiyrgeEyWWK0CfMPS5uLgtFLJhaFu1DFOWRysLIqlv5RL+/Sj
	TEk0OWXJUNlIorN+G70ng5mb3sneuaTRsuNprwraVpGvgrysW6scmPqUBtNYV69E3rIW/z5loBdiE
	CKPGaWLUa+HBu2unx+eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsV-00000004Mie-2XsS;
	Mon, 07 Dec 2026 01:50:55 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsS-00000004MdW-0sea
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 01:50:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608251;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zoE7cPqa5a0Z8Hbhh4eg3zK9hCOwz6Etue3NaKZ32Pc=;
	b=YtkhXQOpud1ryET1mzuUnymTA9ph/67cUevb2hmHeJZnN2RPmySIt1kFxcQuX7swMq56qc
	hFHrI69AckPTTKzCKxT0hxLyIIG3AlU4dkbBKCU6W22MRJawJwXiXlSZL1ykjjUL/7xz4U
	9SPi67qnfbybW19unBGszP+HgBh83Vg=
X-MC-Rep: binary re single
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-618--jztILa2NVS7atX7bz0xqg-1; Mon, 7 Dec 2026 01:50:49 +0000
X-MC-Unique: -jztILa2NVS7atX7bz0xqg-1
X-Mimecast-MFC-AGG-ID: -jztILa2NVS7atX7bz0xqg_1796608249
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e5b2b411cso6249621cf.2
        for <linux-mediatek@lists.infradead.org>; Sun, 06 Dec 2026 17:50:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608249; x=1797213049;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zoE7cPqa5a0Z8Hbhh4eg3zK9hCOwz6Etue3NaKZ32Pc=;
        b=no8kcoryrxYRwpEVlIolLKzeguWzMlVTdSKXWsm461W36W0/PZbDYpPwxETAJC+Ybd
         +zmFmXNMbRtDh7nWPaqLetCHllh8AVrenHqU0Qbf+eDhyBSHzeNRAfLxQ6cc77E0ZeUN
         NIfaor9MRMF6WXWfL2bRZQfjqES6rMqtKbE5sYofUsnEPe7052/fDOgWzVY7hhtlvOXU
         A2BCPMWSWisCytbSpfWRJTxCNRk4FKCZ2JSAGBh0ocac3zCsNPphUBGzOfUM4PDnnpEC
         Vso5Y2KYruO3nUscjB/HgzIhCWerqjb5o/Gd33eRv/grA3XRVdm4MhJ/437JPtqEjsIJ
         Rdlw==
X-Forwarded-Encrypted: i=1; AL+hErFOKFURjgiURrbI0i5EyS1XBl+Ih3+X9YkwozIaOM850fdP1/UiLLIX3I7aszInBpcILIHQncAt/Ss4R5VlEQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8Ekw6KFRPWv/YKW9TTXTTo4TtmQ6wLhhFEuncF4kWI1roPylzD
	SzeDVYSewFAmMIIHT7PySLPhcNGUeDzQY+8ESxnwdHK97vJlT7bMKYBaxo0o3eVAX/6DmhsYUMh
	Bhl8GBDoWKafQN0XYGV3qMYyB/r9zBT1JwmGXU/h9Oy/CjDgMKY+HXenw+njZ3zCIS4zT+8ImkA
	==
X-Gm-Gg: AZFdTZeXSc3taTW9zzIcuaNNkYEaNkWVEr7tTx/hFcUJaNHtQXCCxU5hl/xMMvLu4Lu
	QFnejAEPhDUAHuNd8VPeXKpv8XF37aryeA8TVuS+sKbMOpJjkxjqTH38rYp23lWN8XFSn2Y05tG
	W5ICqSk0Lm4mT8dG5Cw/vdvuocERDc3xBSQAhH48eLiDT6PgYpgBIInDqQWWCLJpKbfFKRlZpx+
	MQLeGYXx1lvftONbLkx3EyrVuVux+FPlw1GML8Sx8fH8v/USQNuRKt0hyLuzOkRq9Fy8zF1omio
	RUCq+PXZQU8p5nY76rUQL2XJjPrBbM39jrELdbwLsjc8IfEC4yBEKBhWMEv1gKlaQuitqrsrIkL
	INlx/eU1b8lRAkp48ninfkOyGpCBViQUCxq6mj86eZ97Bfp+kSHPdo0cupy4Yv6majNTgRXUvVl
	PZrLGY2ArbFrOQct3KQ6t4/KirmTNIt7Qn0+2Mh8c5Ele7PSOTu9Fz87nF
X-Received: by 2002:a05:620a:6f06:b0:949:8bd3:544d with SMTP id af79cd13be357-94a82ddac9cmr1161795985a.58.1796608249109;
        Sun, 06 Dec 2026 17:50:49 -0800 (PST)
X-Received: by 2002:a05:620a:6f06:b0:949:8bd3:544d with SMTP id af79cd13be357-94a82ddac9cmr1161793585a.58.1796608248529;
        Sun, 06 Dec 2026 17:50:48 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:48 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:39 -0500
Subject: [PATCH v4 6/9] clk: qcom: remove icc_sync_state() callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-6-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4818; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=RLvw8UyEqDWcA7I9HPidKeycknEDY71wY3/D6Y/7Ulw=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK4rNEpxz/AK9pux4Xz+Pr3XqzfcFOnQnbCnJn0J7
 +mYlOUrO0pZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZjI91xGhh+ijAU7axWnWD/b
 NGOb4sud38+Gvvx1i8llx78o9wcTrX0YGe7EvnO/k/S8qFb8zZHZs/+8W/mXW1kh9YPj7l+CD6f
 sSOMAAA==
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: otLsxFCu08lDV-FQa_vOZnkbAUyjzsDIsZh7x4oAe0o_1796608249
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_175052_341765_8EE750DC 
X-CRM114-Status: GOOD (  12.96  )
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

Some Qualcomm drivers currently call icc_sync_state(), and it's no
longer necessary to set this up since the clk core framework already
configures all providers to use dev_shared_sync_state(), which calls
icc_sync_state() and clk_sync_state(). Let's go ahead and remove the
icc_sync_state() callback from the qcom clk providers.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/clk/qcom/apss-ipq5424.c  | 1 -
 drivers/clk/qcom/clk-cbf-8996.c  | 3 ---
 drivers/clk/qcom/gcc-ipq5332.c   | 1 -
 drivers/clk/qcom/gcc-ipq5424.c   | 1 -
 drivers/clk/qcom/gcc-ipq9574.c   | 1 -
 drivers/clk/qcom/gcc-ipq9650.c   | 1 -
 drivers/clk/qcom/nsscc-ipq5424.c | 1 -
 drivers/clk/qcom/nsscc-ipq9574.c | 1 -
 8 files changed, 10 deletions(-)

diff --git a/drivers/clk/qcom/apss-ipq5424.c b/drivers/clk/qcom/apss-ipq5424.c
index 1662c83058bc..1a2ee0ad164e 100644
--- a/drivers/clk/qcom/apss-ipq5424.c
+++ b/drivers/clk/qcom/apss-ipq5424.c
@@ -248,7 +248,6 @@ static struct platform_driver apss_ipq5424_driver = {
 	.driver = {
 		.name   = "apss-ipq5424-clk",
 		.of_match_table = apss_ipq5424_match_table,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/clk/qcom/clk-cbf-8996.c b/drivers/clk/qcom/clk-cbf-8996.c
index 0b40ed601f9a..5adfd77c1822 100644
--- a/drivers/clk/qcom/clk-cbf-8996.c
+++ b/drivers/clk/qcom/clk-cbf-8996.c
@@ -249,7 +249,6 @@ static void qcom_msm8996_cbf_icc_remove(struct platform_device *pdev)
 
 	icc_clk_unregister(provider);
 }
-#define qcom_msm8996_cbf_icc_sync_state icc_sync_state
 #else
 static int qcom_msm8996_cbf_icc_register(struct platform_device *pdev,  struct clk_hw *cbf_hw)
 {
@@ -258,7 +257,6 @@ static int qcom_msm8996_cbf_icc_register(struct platform_device *pdev,  struct c
 	return 0;
 }
 #define qcom_msm8996_cbf_icc_remove(pdev) { }
-#define qcom_msm8996_cbf_icc_sync_state NULL
 #endif
 
 static int qcom_msm8996_cbf_probe(struct platform_device *pdev)
@@ -349,7 +347,6 @@ static struct platform_driver qcom_msm8996_cbf_driver = {
 	.driver = {
 		.name = "qcom-msm8996-cbf",
 		.of_match_table = qcom_msm8996_cbf_match_table,
-		.sync_state = qcom_msm8996_cbf_icc_sync_state,
 	},
 };
 
diff --git a/drivers/clk/qcom/gcc-ipq5332.c b/drivers/clk/qcom/gcc-ipq5332.c
index 4625b447c235..042d2a8017a1 100644
--- a/drivers/clk/qcom/gcc-ipq5332.c
+++ b/drivers/clk/qcom/gcc-ipq5332.c
@@ -3307,7 +3307,6 @@ static struct platform_driver gcc_ipq5332_driver = {
 	.driver = {
 		.name = "gcc-ipq5332",
 		.of_match_table = gcc_ipq5332_match_table,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/clk/qcom/gcc-ipq5424.c b/drivers/clk/qcom/gcc-ipq5424.c
index 32243e110b27..c606a22c80e9 100644
--- a/drivers/clk/qcom/gcc-ipq5424.c
+++ b/drivers/clk/qcom/gcc-ipq5424.c
@@ -3311,7 +3311,6 @@ static struct platform_driver gcc_ipq5424_driver = {
 	.driver = {
 		.name   = "qcom,gcc-ipq5424",
 		.of_match_table = gcc_ipq5424_match_table,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/clk/qcom/gcc-ipq9574.c b/drivers/clk/qcom/gcc-ipq9574.c
index 6dc86e686de4..491e27f8d78a 100644
--- a/drivers/clk/qcom/gcc-ipq9574.c
+++ b/drivers/clk/qcom/gcc-ipq9574.c
@@ -4134,7 +4134,6 @@ static struct platform_driver gcc_ipq9574_driver = {
 	.driver = {
 		.name   = "qcom,gcc-ipq9574",
 		.of_match_table = gcc_ipq9574_match_table,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/clk/qcom/gcc-ipq9650.c b/drivers/clk/qcom/gcc-ipq9650.c
index 8c09a757c11d..376a39e408ca 100644
--- a/drivers/clk/qcom/gcc-ipq9650.c
+++ b/drivers/clk/qcom/gcc-ipq9650.c
@@ -3536,7 +3536,6 @@ static struct platform_driver gcc_ipq9650_driver = {
 	.driver = {
 		.name   = "qcom,gcc-ipq9650",
 		.of_match_table = gcc_ipq9650_match_table,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/clk/qcom/nsscc-ipq5424.c b/drivers/clk/qcom/nsscc-ipq5424.c
index 5893c7146180..23b9d37da550 100644
--- a/drivers/clk/qcom/nsscc-ipq5424.c
+++ b/drivers/clk/qcom/nsscc-ipq5424.c
@@ -1331,7 +1331,6 @@ static struct platform_driver nss_cc_ipq5424_driver = {
 		.name = "qcom,ipq5424-nsscc",
 		.of_match_table = nss_cc_ipq5424_match_table,
 		.pm = &nss_cc_ipq5424_pm_ops,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(nss_cc_ipq5424_driver);
diff --git a/drivers/clk/qcom/nsscc-ipq9574.c b/drivers/clk/qcom/nsscc-ipq9574.c
index c8b11b04a7c2..05a4b517718b 100644
--- a/drivers/clk/qcom/nsscc-ipq9574.c
+++ b/drivers/clk/qcom/nsscc-ipq9574.c
@@ -3100,7 +3100,6 @@ static struct platform_driver nss_cc_ipq9574_driver = {
 		.name = "qcom,nsscc-ipq9574",
 		.of_match_table = nss_cc_ipq9574_match_table,
 		.pm = &nss_cc_ipq9574_pm_ops,
-		.sync_state = icc_sync_state,
 	},
 };
 

-- 
2.56.1



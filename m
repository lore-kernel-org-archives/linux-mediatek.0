Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3807606A693
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 06:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1INrJ/jS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImO9td4+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aR9/bcMbVRNc6RFgbLw4QwL8J+Y+zFl3Le2n42tiIvg=; b=1INrJ/jS5pF7OP
	korIY7OXBkoZbDk4Ic6OPtUqZFH8fOR/iik/NhzR3oZSOF8wq158METvrUbbZwcD0YHQ6SCJHNMCK
	/vPBy3Lv1utgjriSu9Y5kMXDe6RJvADfEUWDkMKpp6PGaSnnnt3F2NIriaMj2Gz/59PwE8QTXTr/e
	E82741ellL+9IZZrQ8QMnvNyDWWi3yUhvdTXX9A9VmLn6URiLEwf1Fb8jCeyxZbg5789W4FKocTwt
	MN3gqnSvkYJI/LJVN/U6QswB3nrRv+IOgddz8tijG9R3GY8nhbKWZqzecjAJE86iukSd2WKz60R40
	hOFnTWZ8T5n4y9GwfvMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdidq-0000000CjIU-2bcG;
	Wed, 16 Dec 2026 06:37:34 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdido-0000000CjEy-1Ain
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 06:37:33 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so11367885e9.2
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 22:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403050; x=1798007850; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aR9/bcMbVRNc6RFgbLw4QwL8J+Y+zFl3Le2n42tiIvg=;
        b=ImO9td4+rAkqhOYUDxZmf+q2uUv77kHQV+Jz1cf+mhOetvgJ5WpiABcidrRViD7oxA
         wvJeWc2JlRUeGT/MFXon7tIvA/PKvv9q3eCzI8TTVYSvKWJwtNNw6ZIv6lZb14MQMKiY
         qbLmv7RZudPSVZ64F74brqdHEL1L62brhZHUo67tk4wWhSb3ZR0k+OhZKnMABJwO+fKy
         QQg2flBsxGoFRQ2SuU0DdLqpPbz+qU+N+Ad93ABy96RbdDY6eyH4o6DviLaVy51XKdYi
         Sdv15SzEish2TbB/43dr96T8vxCYFpgmiBcJrhhv47dB9zQ2CsJBjjvmYbNa/qwP/BxZ
         9nGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403050; x=1798007850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aR9/bcMbVRNc6RFgbLw4QwL8J+Y+zFl3Le2n42tiIvg=;
        b=G2FMePIGJ7A9RGbCA/1EL/EVl9dOD/3au+Bq5ew2gOOFMB3tciVOzK5lXkUd+QW5o5
         YQ0m2tqSc8EDhf054Pph1+tPmbz4jz2I6zZwlf/XlorhYPWEwimtNgcZJLwHn22VXmLX
         RcKkmOtWLhFsLYkdkEtuw5V0COAGSdVS2wfARNrjg7mdLb7n3m5CXwPhZWlJDXzQtWHW
         izw0DL9lB5A+G8/2hYAugYpi4yboQrpBRwg5LXwjmYNc/k/x4JKRaUHZ11wxo9wnCSsR
         RwQex94iVscOJlVUdLA5A5/+AXsKNbQceqdJ9HmsC/AXEAhx5SItNFswU7ujqlF0PpiM
         WAvA==
X-Forwarded-Encrypted: i=1; AL+hErGZwQHW9UKtvtWb4sppP/kN7/au5aHDrMYeghNaxE8jNuOcBXerPJdwIGVa6SXekYrZU8YYdUV5rCXosJtPxA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHi02YHBWVbYMfZZBdPE/uEhD6YzUGu3caL/03csht5OJsz+MSj
	p32UCXcFtq/9MpsQdnfaiUBnbaYuZAZw7MBMP74h6+O6CtfeL8QfqVSz
X-Gm-Gg: AZFdTZd5mvhESAU2CR9+yNvbwxsLXxU4AdPKnqDy9qRWOuFHfvtOu/5oxXItmHdPl61
	y34bgInnjxL5NpHjjXv2tpFJOg67d+wQpTtFCrpD4/NGFgdIk8XHVM+0oG+yPXcxvNWJQ0aaHSp
	fBELe0XpCUGGWv+Qhs0SqWpLSLb5xLJkIVjWCH4Upn7jTaZim5HjTd9wN7g3prKSxGx58X3zIhb
	RyjYwIpLrn8adah5WO/OprD7Tew/pUQJ+xFbHPeohdggulrzq0RnKQ3nxNlx0exoTp6ywkvHeTh
	DlLD3W7Ph4/H+ZWI3TqRCRWLAo2Nk10dwpXJvnZdjXD09djERSAqe7fOqS566v0x/kZmUxH2ayS
	Yaq89L1srQdqqvaCR1IdCY0RX8BfWSqC9JtohB4RO4Uw4YqljlG+CYVqHd3zQE61CXU01xR6tjH
	jHhnvOoQmYQLQzUy4JsevdBtzd3DI7uQFyxOiX0/QhqAt4JuonWzU03HjF6e5Q3/FeqwLTkWzgv
	0+opLEMJtmTUTQBAf5jNVEY1IUAR9Mtpb+eyn+E642/T1eIdmTvE3gn29rzQv1oWfZq8ZTrOodv
	uBYBHEo4TQWg3lhyEd0wHDuwTL5qSYQ74BcuJCm3fUjm8BeaHMe+acOaU7d/6cz9niBpkWXwFHh
	qrgaPEQEMcsv1SH0B98aB0mmwWunFnNua0zdcgc9xuPymFH1g9V6f3JQDtc/d5UIWzHb8pprxzd
	AwEQ==
X-Received: by 2002:a05:600c:1390:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bd936b9888mr21907985e9.28.1797403050438;
        Tue, 15 Dec 2026 22:37:30 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm135870945e9.8.2026.12.15.22.37.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:37:30 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v2 2/2] net: airoha: npu: attach passive devfreq scaling
Date: Wed, 16 Dec 2026 07:37:12 +0100
Message-ID: <20261216063717.1771359-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216063717.1771359-1-ansuelsmth@gmail.com>
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_223732_341052_35C0A0E6 
X-CRM114-Status: GOOD (  17.74  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NPU can scale to different operating state from idle to normal to
turbo. Attach a passive devfreq that will scale the NPU frequency with the
CPU with the use of OPP table and opp-required properties.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c  | 60 ++++++++++++++++++++++-
 include/linux/soc/airoha/airoha_offload.h |  3 ++
 2 files changed, 62 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index 4d3195eb00f7..107b2ed61273 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -12,6 +12,8 @@
 #include <linux/of_platform.h>
 #include <linux/of_reserved_mem.h>
 #include <linux/regmap.h>
+#include <linux/pm_opp.h>
+#include <linux/clk.h>
 
 #include "airoha_eth.h"
 
@@ -656,6 +658,62 @@ void airoha_npu_put(struct airoha_npu *npu)
 }
 EXPORT_SYMBOL_GPL(airoha_npu_put);
 
+static int airoha_npu_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+
+	*freq = clk_get_rate(npu->clk);
+
+	return 0;
+}
+
+static int airoha_npu_devfreq_target(struct device *dev, unsigned long *freq,
+				     u32 flags)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+
+	return clk_set_rate(npu->clk, *freq);
+}
+
+static int airoha_npu_devfreq_get_dev_status(struct device *dev,
+					     struct devfreq_dev_status *stat)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+
+	stat->busy_time = 0;
+	stat->total_time = 0;
+	stat->current_frequency = clk_get_rate(npu->clk);
+
+	return 0;
+}
+
+static struct devfreq_dev_profile airoha_npu_devfreq_profile = {
+	.target = airoha_npu_devfreq_target,
+	.get_dev_status = airoha_npu_devfreq_get_dev_status,
+	.get_cur_freq = airoha_npu_devfreq_get_cur_freq
+};
+
+static int airoha_npu_devfreq_probe(struct device *dev)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+	struct devfreq *devfreq;
+	int ret;
+
+	npu->clk = devm_clk_get_optional_enabled(dev, NULL);
+	if (IS_ERR(npu->clk))
+		return dev_err_probe(dev, PTR_ERR(npu->clk), "failed to get clk\n");
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n");
+
+	npu->gov_data.parent_type = CPUFREQ_PARENT_DEV;
+	devfreq = devm_devfreq_add_device(dev, &airoha_npu_devfreq_profile,
+					  DEVFREQ_GOV_PASSIVE, &npu->gov_data);
+
+	return PTR_ERR_OR_ZERO(devfreq);
+}
+
 static const struct airoha_npu_soc_data en7581_npu_soc_data = {
 	.fw_rv32 = {
 		.name = NPU_EN7581_FIRMWARE_RV32,
@@ -804,7 +862,7 @@ static int airoha_npu_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, npu);
 
-	return 0;
+	return airoha_npu_devfreq_probe(dev);
 }
 
 static struct platform_driver airoha_npu_driver = {
diff --git a/include/linux/soc/airoha/airoha_offload.h b/include/linux/soc/airoha/airoha_offload.h
index 7589fccfeef6..ac776dc31487 100644
--- a/include/linux/soc/airoha/airoha_offload.h
+++ b/include/linux/soc/airoha/airoha_offload.h
@@ -6,6 +6,7 @@
 #ifndef AIROHA_OFFLOAD_H
 #define AIROHA_OFFLOAD_H
 
+#include <linux/devfreq.h>
 #include <linux/skbuff.h>
 #include <linux/spinlock.h>
 #include <linux/workqueue.h>
@@ -167,6 +168,8 @@ struct airoha_npu {
 #if (IS_BUILTIN(CONFIG_NET_AIROHA_NPU) || IS_MODULE(CONFIG_NET_AIROHA_NPU))
 	struct device *dev;
 	struct regmap *regmap;
+	struct clk *clk;
+	struct devfreq_passive_data gov_data;
 
 	struct airoha_npu_core {
 		struct airoha_npu *npu;
-- 
2.55.0



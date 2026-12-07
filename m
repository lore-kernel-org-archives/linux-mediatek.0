Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA931606A686
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 21:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CVPZVP7I;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bdc1xxbV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1X/iJ/1S3ZWS93EhrizGq8aB/lCRCqzYi2trWiuY/hQ=; b=CVPZVP7Iejl9el0KmHtA1Tunpf
	nN4pXjoeB8OJpk+mWsv5E8F5a0ToIt8N01vc1L8sr3jXzTM+NUVpBeguR2Bn4EJZV1sBsdeW5/i0C
	QUE2hurqw2oygB0fRzii+Dshp/mKeyFgGBVFTdocTvPR3BlywM/320J9Lzy0l2xDHbGz6DqVHenb3
	t9n/3Hz+m/0V94tIhAb++iqdI7MCQkXqlWgYGXr323+m9Gv6AhovjnhWc4hyFtupG/0C7AIllwUpY
	ADTkMSE5iynl5l+LE22M9ClbwrGyrpSc1I3gMO6y1F82xGmW2oU9O8+j6GpUajF/gKgKHJvmNA7Qm
	p0ZNZGDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagaq-00000007WuE-2UNt;
	Mon, 07 Dec 2026 21:49:56 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagao-00000007WtS-1PL4
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 21:49:55 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2678630f8f.2
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 13:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680192; x=1797284992; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1X/iJ/1S3ZWS93EhrizGq8aB/lCRCqzYi2trWiuY/hQ=;
        b=bdc1xxbVvnThHzEy3aHTNIZvlbfSPralfYBLRKp7gMAMWh4VGLPfGlhh+StEcA1226
         GHfItkkDxKygELYNqdan+pHfNdIQu/rj7SPrJGpk2jyoHgTlwfW09HlbhJ53Z/PzTSMa
         oLlkSDeihle8GFKl70AVOt+W4PxuN+TcrLHeA2eNA/1+hYKVgtFReHpSrf7ARY+EHlFa
         48Wz6OrgUPVOxqT1uLZ8AWB9k5sNWUlSzhMKPffLyuAqp+mA3KNC+H0ej4uo9sszsPSH
         uMS/p3M64wMVGUVic8C9Nuzc4DpGGJT9lB63NAzHEWjhDulLic71oarlIy8wZ7O6lgeq
         36rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680192; x=1797284992;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1X/iJ/1S3ZWS93EhrizGq8aB/lCRCqzYi2trWiuY/hQ=;
        b=t5/TzdCdWTL2bjeqWEAuZsEvWFrZMM8mS2VrGcT4MDJMwUEzdjUQD2ODQIU8mXfodO
         gsV1Hb1jzZ3191cFp5aD2PQ/B7ZGvgu95JJQGvGr+bddgeRW84h+Ggpge5qw/RpRjMCM
         1IgfPdzxdU+zRFo3Tmk3NDPYFY9AzrTV9j0GtRPeVNbqd+JjadMkQJeCsObnWK+dDfKo
         NK03/0s7CL0o4HufzKGuIC/iVq1nTdaGlWXhmPtM2iVlFckxrCI2AFySeME5Eide+FkW
         vDHOnnP9xr0cmT9yYJe0sYR8Xe8ZADwc4SVJSOrJm6G9axAQNUnME8TD9VQWnRANtQI0
         FDjA==
X-Forwarded-Encrypted: i=1; AL+hErGdTdacole2NTE/r5yUOiR2WXiKkIwUtac6jbIww1B3BmtAd02rYvVK6OXZA+DKNpUk5SDcibkGEOFO5mfGSg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9rHwqHH3En9BvsoTMIJqGKRsTAjF2tep1MI9MqWZvCyEc6gsCw
	xIvSmBowhkevCZbT4r42Uy/2YWe7BoQfmvGoqL32TxS1lfONNEffxaXY
X-Gm-Gg: AZFdTZckbhaqGFp3bPbw62fbpUJH/6VpWY25Y0azaLZ0XsDDdJ2d90BNHV45ZN4NYS2
	C50NLUwm9sX3dCkd+TXp6pVvkD+HH7kQIeqj3dGaRFKE8n4k0f6fWh+h3xN2o+v2fBubJUNGEJ7
	8V6LHKuH0MPfQnOVGwbbtIXJ7P6cjKgHtWgfrl4K5uAJX5+KB9WRwup91NYrmhc61CWTHRgQxfy
	frKsIqdaDVGj6WvMWsOheB8S2gK0643/sVU+OLltOjFMyNaSYw4LEZ58nkA58Rfe5GU2aXG67DH
	tO5KZZL9p6zV6c45iG4VBQP4d6aIoq7qT7fz20qcZ4yqrE5qcnv4F2ZK6KHiHNW3GJ5rUFUQcUe
	bL4AIAC7rnhuEqqH+Ob12TkFDxzyj4AoNiuJrMxKqgp56vuXRfm4CtV/ZaN/4iHM+SwaBlvfTr0
	CZwdEsu+ahiUJbscEtp+SQxYjd98ANscQdI0MBfhIJFqEB10ox8duiZce78weFKCorAMH0dTtH9
	SGd1Xw0VqaOVJ5QLZrbQP/iocsb3wiAVyeWwVjegD8O1PQoUor8d3/siUw5ImNGL+TchKONWyKI
	gciVSmgI2zKrgxxrFsMkQ2/Xn51/Q+7H6aW0g2N8Je7ipH4L3v57Mygub4HFTACnIJH2nHzh
X-Received: by 2002:a05:600c:3b0e:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bbeb8bd481mr251492905e9.7.1796680192216;
        Mon, 07 Dec 2026 13:49:52 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:1396:2b87:c9e9:eea6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a19d7sm4806265e9.0.2026.12.07.13.49.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:49:51 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 08 Dec 2026 00:49:48 +0300
Subject: [PATCH] clk: mediatek: Fix module dependency cycle with
 mtk_clk_get_hwv_regmap()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-clk-mtk-hwv-cycle-v1-1-6a63b079d5b9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ7CIBBA0auQWXeSlgWiVzEu2nFqx1ZsAFFDu
 HupLt/i/wyBvXCAk8rgOUmQp6voGgU09e7GKNdq0K02nW4PSMuMjzjj9E5IX1oYrT3q3hBZHgl
 qt3oe5fN7ni9/h9dwZ4r7CErZAJ1ojqt1AAAA
X-Change-ID: 20261207-clk-mtk-hwv-cycle-8892a6cc8efc
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Laura Nao <laura.nao@collabora.com>, Chen-Yu Tsai <wenst@chromium.org>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_134954_443795_DA5BA58F 
X-CRM114-Status: GOOD (  13.97  )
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

clk-mtk.c calls the registration functions of clk-mux.c and clk-gate.c,
and those two call mtk_clk_get_hwv_regmap(), which clk-mtk.c exports.
With COMMON_CLK_MEDIATEK=m each of these files is a module of its own,
so the modules depend on each other and depmod fails in modules_install:

  depmod: ERROR: Cycle detected: clk_mtk -> clk_mux -> clk_mtk
  depmod: ERROR: Cycle detected: clk_mtk -> clk_gate -> clk_mtk
  depmod: ERROR: Found 3 modules in dependency cycles!

Seen on arm64 with MFD_SYSCON=y and COMMON_CLK_MT8196=m as the only
MediaTek clock driver.

Make mtk_clk_get_hwv_regmap() a static inline in clk-mtk.h, so that
clk-mux and clk-gate no longer import anything from clk-mtk.

Fixes: be8999925937 ("clk: mediatek: clk-mux: Add ops for mux gates with HW voter and FENC")
Fixes: e504d3bdb3d0 ("clk: mediatek: clk-gate: Add ops for gates with HW voter")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
The MT6895 clock series [1] adds a third caller in clk-pll.c; with this
fix it needs no change.

Tested by building arm64 with COMMON_CLK_MEDIATEK=m: before the patch
modules_install fails with the depmod errors quoted in the commit
message; after it depmod is clean and clk-mux and clk-gate no longer
depend on clk-mtk. Also built with COMMON_CLK_MEDIATEK=y and with
MFD_SYSCON=n (W=1, no new warnings).

[1] https://lore.kernel.org/r/20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com
---
 drivers/clk/mediatek/clk-mtk.c | 16 ----------------
 drivers/clk/mediatek/clk-mtk.h | 18 +++++++++++++++++-
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 26e5e177929f..f4c4a11724d7 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -731,20 +731,4 @@ void mtk_clk_simple_remove(struct platform_device *pdev)
 }
 EXPORT_SYMBOL_GPL(mtk_clk_simple_remove);
 
-struct regmap *mtk_clk_get_hwv_regmap(struct device_node *node)
-{
-	struct device_node *hwv_node;
-	struct regmap *regmap_hwv;
-
-	hwv_node = of_parse_phandle(node, "mediatek,hardware-voter", 0);
-	if (!hwv_node)
-		return NULL;
-
-	regmap_hwv = device_node_to_regmap(hwv_node);
-	of_node_put(hwv_node);
-
-	return regmap_hwv;
-}
-EXPORT_SYMBOL_GPL(mtk_clk_get_hwv_regmap);
-
 MODULE_LICENSE("GPL");
diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 11939e3e0b38..c109299b9a88 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -10,6 +10,8 @@
 #include <linux/clk-provider.h>
 #include <linux/io.h>
 #include <linux/kernel.h>
+#include <linux/mfd/syscon.h>
+#include <linux/of.h>
 #include <linux/spinlock.h>
 #include <linux/types.h>
 
@@ -272,6 +274,20 @@ int mtk_clk_pdev_probe(struct platform_device *pdev);
 void mtk_clk_pdev_remove(struct platform_device *pdev);
 int mtk_clk_simple_probe(struct platform_device *pdev);
 void mtk_clk_simple_remove(struct platform_device *pdev);
-struct regmap *mtk_clk_get_hwv_regmap(struct device_node *node);
+
+static inline struct regmap *mtk_clk_get_hwv_regmap(struct device_node *node)
+{
+	struct device_node *hwv_node;
+	struct regmap *regmap_hwv;
+
+	hwv_node = of_parse_phandle(node, "mediatek,hardware-voter", 0);
+	if (!hwv_node)
+		return NULL;
+
+	regmap_hwv = device_node_to_regmap(hwv_node);
+	of_node_put(hwv_node);
+
+	return regmap_hwv;
+}
 
 #endif /* __DRV_CLK_MTK_H */

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-clk-mtk-hwv-cycle-8892a6cc8efc

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>



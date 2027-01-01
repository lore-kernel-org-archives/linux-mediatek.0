Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD9A606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 22:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S7DWzPzN;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=n6O+MCUs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6rjXtg5QeUzhHVmyuvjodvljKKx+cYNVeEz+XxjyF50=; b=S7DWzPzNTfwJ4ZSrPB8knkqtLE
	bAseXicLKitKWixmxnSq2/MZ9/UpX9BJ7JD+V/Jwm4njiYV1yeWLuhcTWRvtndglnHLY7x5rYwYpl
	E5TeZJagFs0mK5drwcmBLEo6PmZevAl585jWnD6/V11B1DYUYc4ufH/Y/w0MF+N86KEhkiqiXLp3y
	99mJAALxBTHaeGkBmzXfXFmGpRrHtVELAMghxqcLjCbrapQs+fdTfT8CCQ2y2xpTde1qRm9IBU5BN
	2q49MgtLkiDPcXvSarR0KYJWDxScag8BOFzQGl1P+nYIIr87orYTKZFRZVuxCiMPYtzGsxSqqI5/5
	7K3kFL0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjkxE-00000001wH8-1o6p;
	Fri, 01 Jan 2027 22:18:32 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjkxB-00000001wGL-3Oq1;
	Fri, 01 Jan 2027 22:18:31 +0000
Received: from abreu.speedport.ip (p57bd9057.dip0.t-ipconnect.de [87.189.144.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 7D56F4C442F958;
	Fri, 01 Jan 2027 23:18:14 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	=?UTF-8?q?N=C3=ADcolas=20F=2E=20R=2E=20A=2E=20Prado?= <nfraprado@collabora.com>,
	linux-clk@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: mediatek: pllfh: Do not warn about a missing FHCTL node
Date: Fri,  1 Jan 2027 23:18:07 +0100
Message-ID: <20270101221808.159997-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798841895; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=6rjXtg5QeUzhHVmyuvjodvljKKx+cYNVeEz+XxjyF50=; 
	b=n6O+MCUsmEcNgcybKQ4pShorB3y3xT3MorWl/G3a9noAMHoWWimBWlpsusYQOqYzGcYhPZD9AkHL
	VIELv8ma4NfbI7MrIqfamjfJ3Tg+sFQ2/ktWYpugNdNI3Oal1rLrSz/R59OLbTIEH0iZPUgFAWDELa
	sYDPENZ/ub4mnVyxut7uSCIRuFSXL1j9xkO7nQk8CYsgfO7UY4cZ9+VTDivfzvAhOEHY0pjMkvYCdC
	Zw8IO2jfOIQQmjhpqaRhYq9rK6JX0q1ri7PjPjsyXUTt44swh/Glge+0N4dfTbMYvgREC13zjaJVQM
	qCU2mwDrPBoDp0kVzs/EURMu/SU4o1Yg==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_141830_007171_445F5161 
X-CRM114-Status: GOOD (  11.92  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Acer Chromebook R13 (MT8173), Linux logs the warning below on each
boot:

    cannot find "mediatek,mt8173-fhctl"

Frequency hopping is optional. Without the node, all PLLs are registered
with the normal operations, and nothing is wrong. Commit bb7b3c8e7180
("clk: mediatek: pllfh: Don't log error for missing fhctl node") lowered
the level from error to warning for this reason. It kept the warning to
hint at nodes missing by accident. But only the device trees of MT6795 and
MT8186 have such a node, so all systems with MT8173, MT8192 and MT8195
print the warning, and their users cannot do anything about it.

Print the message with the level info, and say what it means. Use
dev_info(), so that the message names the device.

Tested on the Acer Chromebook R13, which now logs:

    clk-mt8173-apmixed 10209000.clock-controller: No "mediatek,mt8173-fhctl" node, PLL frequency hopping is not used

Cc: Nícolas F. R. A. Prado <nfraprado@collabora.com>
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Code and commit message were written by an LLM (Claude Opus 5.6 in Claude
    Code), which also ran the tests. The tested kernel was commit 4282ca8931bb8
    with this patch, further fixes, and an out-of-tree GPU driver.

 drivers/clk/mediatek/clk-pllfh.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/mediatek/clk-pllfh.c b/drivers/clk/mediatek/clk-pllfh.c
index ae56d4ad66dc8..b5ce47beb4b95 100644
--- a/drivers/clk/mediatek/clk-pllfh.c
+++ b/drivers/clk/mediatek/clk-pllfh.c
@@ -69,7 +69,7 @@ static struct mtk_pllfh_data *get_pllfh_by_id(struct mtk_pllfh_data *pllfhs,
 	return NULL;
 }
 
-static void fhctl_parse_dt(const u8 *compatible_node,
+static void fhctl_parse_dt(struct device *dev, const u8 *compatible_node,
 			   struct mtk_pllfh_data *pllfhs,
 			   int num_fhs)
 {
@@ -80,7 +80,8 @@ static void fhctl_parse_dt(const u8 *compatible_node,
 
 	node = of_find_compatible_node(NULL, NULL, compatible_node);
 	if (!node) {
-		pr_warn("cannot find \"%s\"\n", compatible_node);
+		dev_info(dev, "No \"%s\" node, PLL frequency hopping is not used\n",
+			 compatible_node);
 		return;
 	}
 
@@ -269,7 +270,7 @@ int mtk_clk_register_pllfhs(struct device *dev, const u8 *fhctl_node,
 	int i;
 	struct clk_hw *hw;
 
-	fhctl_parse_dt(fhctl_node, pllfhs, num_fhs);
+	fhctl_parse_dt(dev, fhctl_node, pllfhs, num_fhs);
 
 	base = of_iomap(dev->of_node, 0);
 	if (!base) {

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.56.1



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4008E606A322
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 02:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0CEZtwnX;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NwjIGruw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=a29kNZVz1R+KWZgsR+HtKZit6xd9Wm8hxDu7odJtXr0=; b=0CEZtwnXLx0CgRBShtJGTphTNU
	7fUKT8MaIDgbalFWNa8uM3ouDM5iv1B2qfOSdUPcTqYwChbVfJV5GU79QkcE4oUEQnO995/n3rUg2
	+UKHQrkZqbzh12sRTSjoaelDL1MHu1k1YUuR2+AtGfXCtXGa/0iYfDgALjX+RSmF/z6/lS+urGYbL
	B7CiU8SMKQAxxJFASW7UZn7PlX43xXuqXX5f3MBFMLJ7DHaCRxlOzTC5K8OXFi//IFzq15U6ZWuVt
	Im4+XSVKP2a+lTPhcKqFfKx6JugjJ2fuXgP+GICwn+ZdOXBHHhUBhCPfCL/AAImXBTLHvc3SUHz1T
	HypbHRPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJ1S-0000000GQ9K-408e;
	Fri, 04 Dec 2026 02:27:42 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJ18-0000000GQ5h-1hSJ;
	Fri, 04 Dec 2026 02:27:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=a2
	9kNZVz1R+KWZgsR+HtKZit6xd9Wm8hxDu7odJtXr0=; b=NwjIGruwU3YVCgneWj
	/FIEFP8Vcra1PyQeCM8v8O5ezNoeMCH1X8AJrfooQWsC6pYsbEj20oPAcPFnBGTD
	0S0Wv0NCfFIGmtI1SAUnrz3DPhvf/y+up89nSB/F05ZLZ55w0SHX4lPenG42f4U0
	PN79z3+pzmR/YMmekyXrP7CfU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3N8b7JBJrCPjtLw--.47070S2;
	Fri, 04 Dec 2026 10:27:08 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] wifi: mt76: use IS_REACHABLE(CONFIG_MTD) in mt76_get_of_data_from_mtd()
Date: Fri,  4 Dec 2026 10:27:05 +0800
Message-ID: <179635122516.74470.14840558483174822411@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3N8b7JBJrCPjtLw--.47070S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF45tFyDJw4kCry5Cr4kJFb_yoW8Ar43pF
	WSkayUAr4xGr1kZa1kAan7Zay3Can5J34jgF15Gw18u34Fyw1rtF4Fva4UCr1Yqr1UC3Wa
	yFs8tr9rXF9Yva7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZ0eDUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hyncGsSJPyWTAAA3e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_182726_071332_4CED02F2 
X-CRM114-Status: GOOD (  11.54  )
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
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt76 skips the MTD source for EEPROM data if MTD is modular, including
when the consuming driver is a module. A board describing its EEPROM in
an MTD partition then cannot use that lookup path.

Keep supporting deployed device trees with mediatek,mtd-eeprom. Use
IS_REACHABLE so built-in mt76 does not call into a module-only MTD
provider. Leave the other EEPROM sources and their lookup order alone.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 17f1de56df05 ("mt76: add common code shared between multiple chipsets")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built eeprom.o on x86-64 with GCC 11.4 and W=1 (CONFIG_MT76_CORE=m,
CONFIG_MTD=m). No runtime or hardware test was performed.

 drivers/net/wireless/mediatek/mt76/eeprom.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/eeprom.c b/drivers/net/wireless/mediatek/mt76/eeprom.c
index 93552f6f7f34043559209a1770bcd9266ae1cf09..63a3d0d6ca948ff2dbe160c498885471023582b9 100644
--- a/drivers/net/wireless/mediatek/mt76/eeprom.c
+++ b/drivers/net/wireless/mediatek/mt76/eeprom.c
@@ -37,7 +37,7 @@ static int mt76_get_of_eeprom_data(struct mt76_dev *dev, void *eep, int len)
 
 int mt76_get_of_data_from_mtd(struct mt76_dev *dev, void *eep, int offset, int len)
 {
-#ifdef CONFIG_MTD
+#if IS_REACHABLE(CONFIG_MTD)
 	struct device_node *np = dev->dev->of_node;
 	struct mtd_info *mtd;
 	const __be32 *list;

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106



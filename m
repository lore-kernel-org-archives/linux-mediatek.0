Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB11606A6AC
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 23:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ugshX1FV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lPlyBP1EuOmCpa4vamwHATcEwdcHddhS9dGe2XJDq4A=; b=ugshX1FVHEKqxO
	KRcwBfrZKEIBSQ1sbeE+8IFH7fFMBk3tBBfclPqyoOSBqHcbR6sYHMnU2xczY/jRgbnac8TT93tZk
	6U3O3XnXbuCkIPqLC2jSCOcyn2sA99x9ggmPJJdNeItFsDBvucdfJsP9xvTviw8n3WZEbH6kBmaWt
	CyvL3PydTBwlFLlTThk0yq6whvkP7ZMgE4z3C398WGDl9wrEBTt7PLYJgepWTzrS4rCSrFV43nj/J
	8M+UkNYb3sg5CwW2vbrO/rhVnJ3XZ/T7zJKFBqKWdJn1fiKXnvWa/TPah4Xj5bEI23N3qHqSSBhM/
	Wg0z/+UhF5E8GXSCQxeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQ0B-00000000gs1-46vA;
	Thu, 31 Dec 2026 23:56:11 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQ00-00000000gcD-111e;
	Thu, 31 Dec 2026 23:56:04 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 6510B20233;
	Thu, 31 Dec 2026 23:55:58 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Igor Belwon <igor.belwon@mentallysanemainliners.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 4/6] watchdog: mediatek: Add MT6878 support
Date: Fri,  1 Jan 2027 01:55:47 +0200
Message-ID: <20261231-mt6878-initial-v1-4-6f23e4566dd1@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
References: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_155600_461588_C39AD2B2 
X-CRM114-Status: GOOD (  12.18  )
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
X-Spam-Status: No, score=-22.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Match the MT6878 watchdog for timeout and restart support. The
MT6878 connectivity power sequence uses bit 0 of CONN_PWR_CON in
the system power manager. It does not establish a reset assignment
in the watchdog.

Leave the match data empty to avoid registering MT6589 reset lines
on systems that supply the older fallback compatible.

Link: https://github.com/HelloVolla/android_kernel_modules_volla_mt6878/blob/bc3a2f54403e608257b3f0780002c8355578ce2b/connectivity/conninfra/conn_drv/connv2/platform/mt6878/mt6878_pos_gen.c#L382-L384
Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---

To recover from a connectivity failure, the vendor driver powers
down the shared domain and restarts the radios that were active [1].
The system power manager (SPM) provides the active-low reset for
that domain at bit 0 of CONN_PWR_CON (0x1c001e04) [2].

The connectivity block also has its own reset generator (CONN_RGU_ON).
For example, the Wi-Fi and Bluetooth drivers reset their CPUs through
bit 0 at 0x18000120 and 0x18000124, respectively [3, 4].

I could not verify any independent subsystem reset lines in TOPRGU.
As on MT6833 and MT6895, leaving the match data unset lets the driver
handle timeouts and system restarts without registering a reset
controller.

[1] https://github.com/HelloVolla/android_kernel_modules_volla_mt6878/blob/bc3a2f54403e608257b3f0780002c8355578ce2b/connectivity/conninfra/conn_drv/connv2/core/conninfra_core.c#L529-L545
[2] https://github.com/HelloVolla/android_kernel_device_modules_volla_mt6878/blob/d0edcbdc94a12c557b296e6e821f1c2986a191b0/drivers/misc/mediatek/lpm/modules/include/mt6878/spm_reg.h#L2259-L2269
[3] https://github.com/HelloVolla/android_kernel_modules_volla_mt6878/blob/bc3a2f54403e608257b3f0780002c8355578ce2b/connectivity/wlan/core/gen4m/chips/soc7_0/soc7_0.c#L1356-L1364
[4] https://github.com/HelloVolla/android_kernel_modules_volla_mt6878/blob/bc3a2f54403e608257b3f0780002c8355578ce2b/connectivity/bt/mt66xx/include/btif/platform_6878.h#L1224-L1236

 drivers/watchdog/mtk_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/mtk_wdt.c b/drivers/watchdog/mtk_wdt.c
index 45d56e8b5ef0..e678acd0ffad 100644
--- a/drivers/watchdog/mtk_wdt.c
+++ b/drivers/watchdog/mtk_wdt.c
@@ -657,6 +657,7 @@ static const struct of_device_id mtk_wdt_dt_ids[] = {
 	{ .compatible = "mediatek,mt6795-wdt", .data = &mt6795_data },
 	{ .compatible = "mediatek,mt6797-wdt", .data = &mt6797_data },
 	{ .compatible = "mediatek,mt6833-wdt" },
+	{ .compatible = "mediatek,mt6878-wdt" },
 	{ .compatible = "mediatek,mt6895-wdt" },
 	{ .compatible = "mediatek,mt7629-wdt", .data = &mt7629_data },
 	{ .compatible = "mediatek,mt7986-wdt", .data = &mt7986_data },


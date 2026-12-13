Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F1C606E40D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eHaibkkP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzpfI76Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TMFRLpd5xyOr8hQ343qyFANQGu7ur304u1rKPu3W+2E=; b=eHaibkkPKAnvdnxRyV0SH5yBj4
	NLZWmEj9Lv2ZJ0RhDF4EYnDYlD+mjrBhShEGeTcaDIv3Vyl+cAvPRZmVjDWZvRDdHIgn2qShAuwu8
	0fFP19O07ZqxrM/NGiVVnERPDt/lyQv+TonQKZHq/VFwc7ha8ZTtoUoKPSNCLiIDi+HBiZILhD5OY
	Ht/vMeaaYWgebFLJgvW+Nqct9BG4E3hkH/suGbG/oo1T2SJC0rWnJu0lOXJKQcPBb6G+xeLjqdkGw
	YlhPl7CxKoa/jgBCaf6sV/nyqbbebAMVf1TJAd3NKbqcc6gHDPoifKEzXz0PlCcFRn5xIXXogg3el
	dmKuBTmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2g-00000004C48-2bC3;
	Sun, 13 Dec 2026 08:34:50 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1f-00000004AWe-2RvD;
	Sun, 13 Dec 2026 08:33:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 00A26612FF;
	Sun, 13 Dec 2026 08:33:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150826;
	b=xnhgj6DKcvwe5N7ycHPVxSW97PbmHAx/fGEUQwgj0hiJUgjoUGDc8ojWQyF/nWAJ0OAL
	 kIxTLUoTg8kp4zcUjzbt3MV9DQIiUG3lnX6KUGOtlkfP/BFV4iDmfdEn+pPYIIUtQFA4N
	 95Eaw5qM77tLcAJvhl04/+mYgZkq7i8ErtjQS1S861TVOyNJOsXT+WOAGWFKHV++Vf4Ly
	 kayAhLFgVoqWP39vs6PtMjUKL6niRR4dumRxKx+YNt0rE0r/u+fjil24c5QS8xottqnbN
	 tBbsq7U0/z8O/Yk1DNId8cCF7MozJ+5372AlwDl/NwKv9EZgH37Fep15v3VCUoA1pdw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150826;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TMFRLpd5xyOr8hQ343qyFANQGu7ur304u1rKPu3W+2E=;
	b=cMb10OKxjLjvvBYqaW51MztbWG0VWauTEwlDP348C9i+EHs+2YETbRdKGbEQqs81k+U/
	 cocO18BtR3R/Olt2DBYIeI+p8l6IKVG+M/mtoD5gMJ8U91wCn8bF3WcmScstGAssmtqYH
	 MSziVnWneLBiJj4ayzUNmcdD+wrXvcUSzZVJe9YQWW65+2TK/6bNkt8WFMukc8SygYY2O
	 iZNpGsj7+2BPQPu5eT5b+iBnzBI4t+dNBfj/1a0c4njLhlNY82Y82IsOUzpu+JMcgyH9r
	 WTMyNmJ4lqqTWHnwd0EEATwfl3NMEnNI0qEQ/WpQ4kqtP8EKFvrhxiqXQ3elqnUxNxg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E12A1F0157F;
	Sun, 13 Dec 2026 08:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150826;
	bh=TMFRLpd5xyOr8hQ343qyFANQGu7ur304u1rKPu3W+2E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kzpfI76QA/npMhew/ZLPbTpl7q7yV6T6neLGk2SrEq+XJ1tk+Qnrm7DJTq5H0+CeJ
	 RmdC3oLNIHjd3kLmOPgJwiDmMAK9p2QYoubeoqNgIEn0pSuna1w3t1FzRZq8BhX8+V
	 vBZoup/BbxbtG3txMsPh2uy0G5CBSWNOI4MV877GeRTeCZ3NZQ28unrLOtGX4DZoEd
	 kyna8wRlmoEucVSjZqp/B3r9Vngpn08Hl+hhlAa2WmVUIUcEAPBy4uxR9kGl7wfKau
	 IKdNh0WAiCbmKQmIp1INpeADjWKVrptWhSHFCkyk71lsVPtjwkc9hmoHk9S5sCGqXg
	 Y1uYEj8AA1IQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0C6D0532E5;
	Sun, 13 Dec 2026 08:33:45 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:45 +0530
Subject: [PATCH 3/6] pmdomain: mediatek: Undo the bus protection of a
 failed power off
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-pmdomain-v1-3-325880e0685d@yahoo.com>
References: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
In-Reply-To: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150822; l=4313;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=PSlxfrskfLNu/IGUEY/0QMLPe2Fwk1GPhEgGwtw9sZM=;
 b=FWvRm1MQP/P4g6m01+0fWu4A3L8AM4u1ohJVfpXKgKZyuSdLA8DXg8wJJ92GuVsVPVWegozIk
 iHAuFeHIfwKBF5wyfEtowoIic8BFlzR2h9PqU0xf8zBxwxSV75QNNLw
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

When enabling one of the bus protection steps of a domain times out
during power off, scpsys_power_off_internal() returns the error and
genpd keeps the domain on, but the bus protection steps that were already
enabled stay so. The domain is then on, but with part of its bus
isolated from the rest of the system.

That happens on MT6983 when the VDE1 video decoder domain is powered off
while its SMI arbiter can't acknowledge the protection request:

  vdec1: bus protection 0x100000 at 0xc1c failed: -110 (rollback 0)

Disable the protection steps already enabled when a later one fails,
in reverse order, so the domain stays usable.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/pmdomain/mediatek/mtk-pm-domains.c | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
index 29759aee5107..ae2119949e1d 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
@@ -271,7 +271,9 @@ static int scpsys_bus_protect_set(struct scpsys_domain *pd,
 					MTK_POLL_DELAY_US, MTK_POLL_TIMEOUT);
 }
 
-static int scpsys_bus_protect_enable(struct scpsys_domain *pd, u8 flags)
+static int scpsys_bus_protect_disable(struct scpsys_domain *pd, u8 flags, int last);
+
+static int scpsys_bus_protect_enable(struct scpsys_domain *pd, u8 flags, bool rollback)
 {
 	for (int i = 0; i < SPM_MAX_BUS_PROT_DATA; i++) {
 		const struct scpsys_bus_prot_data *bpd = &pd->data->bp_cfg[i];
@@ -288,6 +290,14 @@ static int scpsys_bus_protect_enable(struct scpsys_domain *pd, u8 flags)
 			ret = scpsys_bus_protect_clear(pd, bpd);
 		else
 			ret = scpsys_bus_protect_set(pd, bpd);
+		if (ret && rollback) {
+			int undo = scpsys_bus_protect_disable(pd, flags, i);
+
+			dev_warn_ratelimited(pd->scpsys->dev,
+					     "%s: bus protection %#x at %#x failed: %d (rollback %d)\n",
+					     pd->genpd.name, bpd->bus_prot_set_clr_mask,
+					     bpd->bus_prot_sta, ret, undo);
+		}
 		if (ret)
 			return ret;
 	}
@@ -295,9 +305,9 @@ static int scpsys_bus_protect_enable(struct scpsys_domain *pd, u8 flags)
 	return 0;
 }
 
-static int scpsys_bus_protect_disable(struct scpsys_domain *pd, u8 flags)
+static int scpsys_bus_protect_disable(struct scpsys_domain *pd, u8 flags, int last)
 {
-	for (int i = SPM_MAX_BUS_PROT_DATA - 1; i >= 0; i--) {
+	for (int i = last; i >= 0; i--) {
 		const struct scpsys_bus_prot_data *bpd = &pd->data->bp_cfg[i];
 		int ret;
 
@@ -743,7 +753,7 @@ static int scpsys_power_on(struct generic_pm_domain *genpd)
 	 * into two parts, one is set before subsys clocks enabled, and another
 	 * need to enable after subsys clocks enable.
 	 */
-	ret = scpsys_bus_protect_disable(pd, BUS_PROT_IGNORE_SUBCLK);
+	ret = scpsys_bus_protect_disable(pd, BUS_PROT_IGNORE_SUBCLK, SPM_MAX_BUS_PROT_DATA - 1);
 	if (ret < 0)
 		goto err_pwr_ack;
 
@@ -766,7 +776,7 @@ static int scpsys_power_on(struct generic_pm_domain *genpd)
 			goto err_disable_subsys_clks;
 	}
 
-	ret = scpsys_bus_protect_disable(pd, 0);
+	ret = scpsys_bus_protect_disable(pd, 0, SPM_MAX_BUS_PROT_DATA - 1);
 	if (ret < 0)
 		goto err_disable_sram;
 
@@ -780,7 +790,7 @@ static int scpsys_power_on(struct generic_pm_domain *genpd)
 	return 0;
 
 err_enable_bus_protect:
-	scpsys_bus_protect_enable(pd, 0);
+	scpsys_bus_protect_enable(pd, 0, false);
 err_disable_sram:
 	if (!MTK_SCPD_CAPS(pd, MTK_SCPD_SIMPLE_PWRSEQ) &&
 	    !MTK_SCPD_CAPS(pd, MTK_SCPD_MODEM_SECURE_PWRSEQ))
@@ -801,7 +811,8 @@ static int scpsys_power_off_internal(struct scpsys_domain *pd)
 	struct scpsys *scpsys = pd->scpsys;
 	int ret;
 
-	ret = scpsys_bus_protect_enable(pd, 0);
+	/* genpd leaves an unsuccessful power-off domain on. Restore its bus. */
+	ret = scpsys_bus_protect_enable(pd, 0, true);
 	if (ret < 0)
 		return ret;
 
@@ -821,7 +832,7 @@ static int scpsys_power_off_internal(struct scpsys_domain *pd)
 
 	clk_bulk_disable_unprepare(pd->num_subsys_clks, pd->subsys_clks);
 
-	ret = scpsys_bus_protect_enable(pd, BUS_PROT_IGNORE_SUBCLK);
+	ret = scpsys_bus_protect_enable(pd, BUS_PROT_IGNORE_SUBCLK, false);
 	if (ret < 0)
 		return ret;
 

-- 
2.56.1




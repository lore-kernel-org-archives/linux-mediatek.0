Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E55606A336
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 16:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gPxmCZ2t;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SDw739Ye
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OkgcURPMfKKesoEiFLxNTHk1iu5hfCtJZEHJqPzuCCY=; b=gPxmCZ2t4wAcEKe+rmaq75GOSF
	NX/u+e9Rk3Qbni+YsBQjAxpvD13kJkohJd/o4s1xnBTkKACMQSFtPPF8v/WmWnFU3ez+9UXo+FaBw
	bQRD8dP1xnTCc+KfHOLoegdpb2Bp9JSsQxUZ+pzDS2dBgBqYtiAxj0ynyjC0Zd5cS0SyMMKgLrOlM
	L+EXNleK468OvaTKFZ7JuZ/H7WX2vpHJ6xBKJGwjkUgR3SK+sa/SLWsDri3B90FlowDzaDefSo/Mz
	CcoGQCtQq6/wHdLH6KT3RZeYeJeRy325sw5OeWXNQc7mnTIDYzu51r70rXpMcxTyAijQ0ef5n1B6d
	sdxOo2Lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmmV-00000005LPP-39Yq;
	Sun, 13 Dec 2026 16:50:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmmL-00000005LIY-3wCF;
	Sun, 13 Dec 2026 16:50:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5057344375;
	Sun, 13 Dec 2026 16:50:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180629;
	b=sPUOunQNTrUmL9REHNugFDf0m3AkFBJydSZkN5I7eCAkOl5Vg2IPmvE9CXp2VTC/iX1y
	 UgByEV6jQx56bW5cMaFbKTfarrxq0Gj8Mn7eYRZVqp8Cy298k3ZMWaELCRmdn1pFiVosM
	 hnePBYhHSgASEWHsMzS0wURrG7up9H63JMvFdTSRL7GXxvcSP9R1VdOuBZ5DRVCR9tt1t
	 +SpAvxw+05y/VNXdPZYnTTGHlCJcDamgkRR2eqIwahSGKrxOHat1eKk7ZAf7D1nenDEyB
	 U5VSIGJKKsIa3NrZ8hSk6JXlh8OZMgwlZCAOcoYP87hVuaA38n4GY3eLkLnwX9D2uVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180629;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OkgcURPMfKKesoEiFLxNTHk1iu5hfCtJZEHJqPzuCCY=;
	b=LxcyU85p4yTkUPSVCW7P+Q2C29Qiuz1SEhbokykpmpxY8HDRnkQ9Pry704tjcNit3O0d
	 UEbpFQvod/Esqh/EsEXme29SEFZ2LWxf8BON36l+XhTD+DHlaO2byZd1IcWNqSNNvahle
	 mHgBRScN1AGVXxP+2by0u6r8jAPu0xRLF++EhHy3aca1+OEXSnx0rfnbgEN7aMetDDktP
	 cUAbzkn5kMznLAxl+ydFQd6ioP4WWtrYOycFeyOVZ0YbWn0G+bxJB1afFSV4zXlL9mDni
	 isVKe23iiywGDhpJjgOTXLVL0YhJTtTAaL4xeJe5krlesdGV4ZnKxrTQZuuJtlxRHqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AAA581F01563;
	Sun, 13 Dec 2026 16:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180629;
	bh=OkgcURPMfKKesoEiFLxNTHk1iu5hfCtJZEHJqPzuCCY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SDw739YefPTEdqm4aFQ2aUyp3wu7E9gTpg6UND8HFqu5KvBxHsJrvIReHIojQElMu
	 TmZ3VTQFdLzu4vc2nksXUbarszxTgEC2gPV/U9ymziziB1A9QCvDdKTKwy83KNEnX/
	 IYndY/6PejrXjQuUqNserRsS23OcLRD5ctvY+pHSaD8akNwt/EB6xKxBkrXM8v2B1E
	 8IoJ6baJUbygeFKNu7Ai3fRyb+gSZ0WdsCckUljRetCJr7si3w1VaYa8zBWqso1aH4
	 gtfTTQCsHe/hvSzi13F+OaWD9bJzzJMyu/1VD09Nl5Sp/V/q0Iou4bbypuUljW3EMJ
	 8rSivNjmyV+Qg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B87B5358E;
	Sun, 13 Dec 2026 16:50:28 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:28 +0530
Subject: [PATCH v2 2/2] watchdog: mtk_wdt: Add MT6983 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-wdt-v2-2-8c7bb9d40275@yahoo.com>
References: <20261213-aries-wdt-v2-0-8c7bb9d40275@yahoo.com>
In-Reply-To: <20261213-aries-wdt-v2-0-8c7bb9d40275@yahoo.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180626; l=944;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=1HPg3HcBdr6DZBw++lZMum9r87Issj0qyqwaIPrcIA0=;
 b=iMBAj2AkqrXadJAsp9N++MeTMVh/WyMf2OhH/ik30UIDEnNcWhqovcjP6jfoavgFzbBk7VRUD
 3oHJa7YEfyaASFGJdKZmJtT2GnMWKQ0bkz25M5DvKwDG/Y8ufzcjp49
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

Add the MT6983 (Dimensity 9000) watchdog. Its TOPRGU resets are not
described, so like for the MT6895, no reset controller is registered.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/watchdog/mtk_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/mtk_wdt.c b/drivers/watchdog/mtk_wdt.c
index 45d56e8b5ef0..a2c9df202583 100644
--- a/drivers/watchdog/mtk_wdt.c
+++ b/drivers/watchdog/mtk_wdt.c
@@ -658,6 +658,7 @@ static const struct of_device_id mtk_wdt_dt_ids[] = {
 	{ .compatible = "mediatek,mt6797-wdt", .data = &mt6797_data },
 	{ .compatible = "mediatek,mt6833-wdt" },
 	{ .compatible = "mediatek,mt6895-wdt" },
+	{ .compatible = "mediatek,mt6983-wdt" },
 	{ .compatible = "mediatek,mt7629-wdt", .data = &mt7629_data },
 	{ .compatible = "mediatek,mt7986-wdt", .data = &mt7986_data },
 	{ .compatible = "mediatek,mt7988-wdt", .data = &mt7988_data },

-- 
2.56.1




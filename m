Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8147606A692
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 05:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WhXibd2m;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikRNsQVw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l3EUPsP8bS7nSUU+ZJ6XdnPhKAzIorVWdT34titxkkk=; b=WhXibd2mhTFtFV40+PxZhrgHVm
	7rdgQ2zFZ13uquuXOcKem8w0UjXdUv1tUfkEAAja+vQuydV2H2LdRjJZXKybs1whYu4qfcSRikpqM
	5Jly4d69GkrzQoOZF3vlYCUcVbkoCuNzEi+r8t+dB05K8Lml2i8pgWekGBbM8FDP3hw8ti5CjJeHM
	XYTKTAkZdpFOIMXC82PFbbecJ4sAOaib6Jr8sW6w7hKLlXQxfJm1JmojbdqP3sZWdXCZBB+Txgss5
	0C4OSQpgOYbnO92tA8lL0gP5yzP5ZJc8I/ofsNEDGrGLwyncWLoE01bxI0Lm+OEkZ+10V5GLztSK4
	PD5TFlMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ6r-00000001Cbz-2nep;
	Fri, 18 Dec 2026 05:02:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ6q-00000001CaF-1OEx;
	Fri, 18 Dec 2026 05:02:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0C027459D0;
	Fri, 18 Dec 2026 05:02:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797570143;
	b=nCtqZ6UeMdwxnTAgOfyUtaCguY6oA5T9ZTik6tJEuun2O8F6x1VJnHoTzODBhBn67WSr
	 fuUZME0wa3RGDYzh6QcCLV+WOX++5w9rB2n5GIPe2vsPqMzSroMKzVHIFeC4zsVrJy2Vd
	 0Qaz00zg9SP/3C07mmFvLWU7MxbN4KTzgBdEUcyJoj/XiDn5mmTqkPXBaFWQNRdWulew/
	 1BBMZ6/t+c9rKfJh50U7yTdlnHcbet5z3/1R/Gv9+Ewsbp9QkpK2PBDBY03HkFkTvlMQQ
	 Ody23YGA34NEEOBjutY4So4qgSSBdBTisc8hKsy1p3OM5p/sd6rRL4pa2DqOL71P3HQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797570143;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l3EUPsP8bS7nSUU+ZJ6XdnPhKAzIorVWdT34titxkkk=;
	b=V7D3qCDMMGwzL/D299iqsmRPe6hzhrDdFbCaRuFlGVoGZlFu8VD8kvazrnZ1mOsLIwwM
	 udxnMrFzqttJgPFJCHOcqfRE5+zUUNODB/In6n5FkA/fpKDDnL3yH85mL8W2RvhzhDKYb
	 /4j+HpkTVcWVJtBy5ond1/kCHsNqQtet0m6MtV4CmJSSH6Gw+2Slt4/Xdv8YCQ+PGqtzs
	 bcpBTJMSumDeSXV+/r5Cg/3rAXuQQyyrqVh8GitlRoaVQDjW3q4FEHWaHqD8pgh8hmvxG
	 kLobBGhXhqAVCmGgrjj9+xLd9ldPFd81ZIN6nTcJBMbEVcmhWT7XDcEzRTQmPkSYDbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D31F61F000DC;
	Fri, 18 Dec 2026 05:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570143;
	bh=l3EUPsP8bS7nSUU+ZJ6XdnPhKAzIorVWdT34titxkkk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ikRNsQVwPpOmw/OOYaXd4n8pTMvQro+XNGUtyYakjyr/shn4rgFujuMRqVNTWL7zm
	 fHLfUGtt49T0W6HpXK8btGOKca199f+I3EX6FBYdKw1k2Jjc1e6QGbL/A9J9oUPPht
	 IDDEoewZM5OjRA84rJhZ4DFD2YxMojzFtaUjShVGqleNx4EE4IaIQyYxOTsbjJTCeY
	 KxTQlsqS8waG0Ap8rBFqOQvT79zgNXpP+5up+LlTLDDjyzwDuA4HCn4IxaPkLaeHdc
	 /tmUWtNDT4c98wt6ZlmOuB0NPsAru6FnUiwnfrbuzWalsJb45dhInRc7aLcfHXLYow
	 A7ZW1rQSrh1WQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5E90A495E7;
	Fri, 18 Dec 2026 05:02:22 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 00:02:09 -0500
Subject: [PATCH 3/6] watchdog: mediatek: add MT6835
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-b4-mt6835-minimal-v1-3-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-watchdog@vger.kernel.org, Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797570141; l=1261;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=WojouCWxpa5etIoIDCmhbGPCM2PWG0AuYGVYtU32BWA=;
 b=uonh/B9dTe2JP6ejmkBzt16KdE8g94jwJMDwBXB1j35rS2r+TKUAScQtD0qm8L6bQZaqwlP1u
 CjwTJ7sGSQ+Bc9AflFRidtU9V2CfZs41jEcqf766blBQQKNv9UH1nAI
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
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
Reply-To: jimmie.lin@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haipeng Lin <jimmie.lin@gmail.com>

Add the compatible entry for the MediaTek MT6835 TOPRGU watchdog.

MT6835 watchdog registers match MT6589 but the TOPRGU reset layout is
not known from the downstream GPL release, so no match data is provided
and no reset controller is registered.

The driver is needed to stop the Motorola Moto Pad (2026) from
resetting after boot as the bootloader on this device leaves the
watchdog running with a 31 s timeout.

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
 drivers/watchdog/mtk_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/mtk_wdt.c b/drivers/watchdog/mtk_wdt.c
index 1630ab65d593..0703368bb1d1 100644
--- a/drivers/watchdog/mtk_wdt.c
+++ b/drivers/watchdog/mtk_wdt.c
@@ -595,6 +595,7 @@ static const struct of_device_id mtk_wdt_dt_ids[] = {
 	{ .compatible = "mediatek,mt6589-wdt", .data = &mt6589_data },
 	{ .compatible = "mediatek,mt6735-wdt", .data = &mt6735_data },
 	{ .compatible = "mediatek,mt6795-wdt", .data = &mt6795_data },
+	{ .compatible = "mediatek,mt6835-wdt" },
 	{ .compatible = "mediatek,mt7986-wdt", .data = &mt7986_data },
 	{ .compatible = "mediatek,mt7988-wdt", .data = &mt7988_data },
 	{ .compatible = "mediatek,mt8167-wdt", .data = &mt8167_data },

-- 
2.56.1




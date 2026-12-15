Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120D9606A33E
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 01:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b18uZDMC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPaOP7xR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dSC0vm8nUB+849/eWkoD4NNMgXCENPWMETK04WXEuSY=; b=b18uZDMCOxE0TGtAih7mZIOGzV
	ozVL6md+MqV6zpp/ghjUHQvThB55Fe6VyfZVXiCFotsZWbBxP+bzLhVYolhEwndoocaCvq4C5UAky
	vHkyEKSCf1GMCu544QBB7AUQv9O4gIzkRgAZdlXC7wa0moyRPMuPO+duKAY9iQrtiIYhVycPaqqD0
	XwGT3dkO111cBkUAHZ7nO4K2xzrnjW7rZjkAS5wDUsR610lcHmxSQ9vmoIA0uAJ4EauqbV7ZNPLUt
	jeCBAYa02/6YiWssKc632WDMbfKndov4g/1kp9YJ8kcLas6stf5cYwkxiezCgJ2CwILuHi3rwIzIR
	slI3IoWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdH4V-00000009Mai-2V0p;
	Tue, 15 Dec 2026 01:11:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdH4U-00000009MaC-1Soa;
	Tue, 15 Dec 2026 01:11:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B998F42E55;
	Tue, 15 Dec 2026 01:11:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297073;
	b=uUNCyc9qUmpnxhyuKgPBmqnTMbsJLTOc7O881sjDPrqjntOxDQokc6dmAEjGwnA28O9t
	 Haddf68Z9qQOGBDNCfnPNJz/KZMBYcbfjFWU6zsuPPzo5Na6YWzIuMCIRgUibJbUqIhEi
	 jceAZ0VBArbfTbFhqQ3hEat+2unIZ/VWjY2kOhlK+x75XDlOc1NrO8M0gkLqEL3eHqfDM
	 LgqecdhGOeipIonMQqSzTkQkTns446N+KR/zbW5FZAYeDhiJ5Iad/3dPkJZBrmplpFs9U
	 mEAZ0X+ZQDSfaxNK71wD/T6oorlrtPFyycQ9FSb128kptWrpJllLZcM6BatkKrhU4yA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297073;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=dSC0vm8nUB+849/eWkoD4NNMgXCENPWMETK04WXEuSY=;
	b=RbkQJfgql4begYbn8zMtTRqOiDgXKUI5rzEasqsPt0MdTjktb7wotpFFjTuhGs6eNhWu
	 FrcBFTaM76xNchU9SuCaIg+tN7oBWDN6s3snI6TodWeQk6GP3eS6ovGS7QUv1IKnM8GaJ
	 tq1sfx5FXsfxHkR8ytmf+y15o5OzLan3cGm+gfEaQD0oe3mbIO7XwPEAugnqa8CQW7jKr
	 rmZdgVkzMKYLsnf8im0CvcrJW0vMXNd2O576NGD9WSzr1kXgqVnJz267ZJVWmWmFtB74A
	 TXtuEAJeLbujkNxPS9VPQmEscCurPcsu+qyEJXgOGZJBEeDwtWfAtsvUhS1R1DmH8Qg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 16F441F00936;
	Tue, 15 Dec 2026 01:11:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297073;
	bh=dSC0vm8nUB+849/eWkoD4NNMgXCENPWMETK04WXEuSY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lPaOP7xRUk6YaSYTLFYthoSUgJcRmNocizPcFq8+d+4H008pG7SWwjARN0uXjq3X4
	 N/7tgHTta1dUdsSowOWlk710pJdjQGgxHG1K1JvIp2UoLXr6fmGoXWz5IzoBrDod4a
	 7P/1COFJxvYIyf6oiSC7rw//Hs4feMPodCqSuazubRuPRiaHVnosLbgGOjy7y+M5IX
	 5d/8d5w3Ck+CY7Yr9DnfQOzFcdk/kX6Sid2PKwDneRlDgKY6Y9b3xPLNzH77xFDXyu
	 s+MyefFHtKSbNOUwvHyvNd47d1vXqh2o/lhAYO8mWoYxYOrzMmZECC2qrGYME4TB/E
	 125sGEvZJL1xg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6A03F53E60;
	Tue, 15 Dec 2026 01:11:12 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Subject: [PATCH mt76 0/2] wifi: mt76: do not read the MMIO state on USB and
 SDIO devices
Date: Mon, 14 Dec 2026 20:11:11 -0500
Message-Id: <20261214-b4-disp-a0e973f2-v1-0-066a18287ea7@proton.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMAwAf2Xk2UCbjY75K+LD2qQawTmaKYOxf
 1/Vxzu428CkqBicmw2KfNT0NVXwpwbSfZxugsqVgRwFT77D2CGrzTg6Gfo2E+bkWuYwcHQENZu
 LZF1/yws8lz7A9W/tHR+Slu8N9v0A34LCl3oAAAA=
X-Change-ID: 20261214-b4-disp-a0e973f2-fc03dd69db02
To: Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: linux-mediatek@lists.infradead.org, 
 Peter Chiu <chui-hao.chiu@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sujuan Chen <sujuan.chen@mediatek.com>, linux-wireless@vger.kernel.org, 
 Shayne Chen <shayne.chen@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797297071; l=2652;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=Hs5xafpHcGR+E/er0kjJTNGe0mGAf5bpsAXR7XEPHwo=;
 b=dza5xR7qfPGQFHep8uFn/wo/oIx2jcRwtPo2IIlAdAzGPxkOiJsLETmDDJgLlsAJajbzzLeLq
 SWkgjXcmeNTBny3C/hN4k8ysxVDVqTRjPdEjeEasKDz5mPa2SJaCn+G
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: hexlabsecurity@proton.me
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

struct mt76_dev keeps the MMIO, USB and SDIO state in one union. Some
code that runs for every bus reads the MMIO part without checking the
bus first. On a USB or SDIO device, that code reads fields of struct
mt76_usb or struct mt76_sdio instead. Commits 5683e1488aa9 ("wifi: mt76:
connac: do not check WED status for non-mmio devices") and 7981aca2bd28
("wifi: mt76: restrict NPU/PPE active checks to MMIO devices") fixed
some of these reads. These two patches, on the mt76 tree (b46b0a6506b6),
fix the ones that are left:

  1/2  mt76_npu_deinit() can pass a field of struct mt76_usb to
       airoha_npu_put() or airoha_ppe_put_dev(): an oops when the USB
       device is removed
  2/2  the WED checks in the RX and TX paths read a field of the bus
       struct: RX frames can skip mt76_rx_aggr_reorder()

The two do not depend on each other. Each bug needs a config symbol: for
1/2, CONFIG_MT76_NPU without CONFIG_NET_MEDIATEK_SOC_WED; for 2/2,
CONFIG_NET_MEDIATEK_SOC_WED. Which field each one reads also depends on
the layout of struct mutex and struct mt76_usb, so the effect changes
between kernel versions. Each patch's notes, below its --- line, give
the layouts and the before and after results.

Tested with a software model of the MT7921U (raw_gadget on dummy_hcd)
under KASAN. 1/2: in two kernels built with the NPU symbols, v7.4-rc5
and v7.0 plus 7981aca2bd28, and with the mt76 directory from the mt76
tree built on that v7.4-rc5 kernel. 2/2: on the mt76 tree and on v7.0
plus 7981aca2bd28, with only the mt76 directory built with the WED
symbol.

With every mt76 driver enabled (139 objects, x86_64, neither symbol
set), the mt76 directory compiles with W=1 and passes sparse (C=2)
without a warning, before and after 2/2. npu.c is not built in that
config; the test kernels for 1/2 compiled it with CONFIG_WERROR.

With both patches applied, I found no other read of dev->mmio in code
that a USB or SDIO device runs (by reading the mt76 directory at
b46b0a6506b6).

---
Bryam Vargas (2):
      wifi: mt76: release the NPU state only for MMIO devices
      wifi: mt76: check the WED state only for MMIO devices

 drivers/net/wireless/mediatek/mt76/mac80211.c        | 3 ++-
 drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c | 2 +-
 drivers/net/wireless/mediatek/mt76/npu.c             | 4 ++++
 drivers/net/wireless/mediatek/mt76/tx.c              | 3 ++-
 4 files changed, 9 insertions(+), 3 deletions(-)
---
base-commit: b46b0a6506b6880c791b38c115ee236fcba2d65d
change-id: 20261214-b4-disp-a0e973f2-fc03dd69db02

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>




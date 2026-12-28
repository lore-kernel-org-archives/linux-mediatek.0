Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25594606A683
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 04:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wxYtDyZV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vn6y8Sqt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DdGtfbfeyWSn9kCJiCqaku3zxzP0o+D/Vm7081GSkxs=; b=wxYtDyZVFwMuJ+XzLsv0UUi5GO
	4nPAy5Ni6U4pZcSJ8qifNUcItkgGK4i4YylHRyFI3D8qVkLyA8XEF/hHkfszGO1S46BYyyHTcjJ2k
	+esj8SPkWbqgYkkv9/35c6PFtqVLhKX21C80hScS+hYmddc6ZMoZMxPORaqYy/O2bu6S6YEg+qOZU
	eRm2XMTfec5wq5EG2igSzF2wIcFpq4K34InxAMcl0P3OXpOMnnhQUPX5pNgP16qZ2vqyvT+dxZcaV
	3XY6IWLsZBPqVgOtC7zghYXv6WGI5pktt7oimz8yLs7q8rgkzlDVxwORJiZmJkmxRgPxWfPNGHefq
	D9GpboNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi29F-00000001YSn-3ByB;
	Mon, 28 Dec 2026 04:15:49 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi29E-00000001YSE-0JJ0
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 04:15:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 28D64433B9;
	Mon, 28 Dec 2026 04:15:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798431346;
	b=loWCAGkuJ9aG8TCBGuRthIRthMQxSW6XQaFV4YXvF0chg1mSF7A9vH9YiMOA+vZJcjN+
	 Im2o+mzXsim3llib+mHuAFWlJqyzrgUxEsSH8XqjafDCIjdwLaOi4RdeCDR2Cio9Drvs/
	 PDSaxQmYBZf7Z3WpDBDEO5ONBZHV7kWfEl4lmLdiMexzDOwrRWyZDyhg0cltyYyvrjsiP
	 Og+S1qrcMaNcFAWdJUSkRPuTwKGOLHM6gegV1n4CF3iGKtznHLNpfm+fOG6uYCasOCkft
	 V08oPw7kPODnTUF3oZ7nrLUAQD+84oC/ncJi+udLPbPcWgAK7OhhO8h/TRuxJSPzRvw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798431346;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DdGtfbfeyWSn9kCJiCqaku3zxzP0o+D/Vm7081GSkxs=;
	b=QKEOdO1AoE+iBNCTThWw4dKsTuV8/qdKkvxcahHH+ingDrpBFNhyyfeS+/6IQaI7r+tR
	 C6heEDra9ao1kGbB7vtos+lKk4z3e/Hdg/uBlsPV4cLgPRIdUfHID/g3m3pQbXE+eqgmz
	 o8RhlDrKvFtxqFWGwp/6po+H2fB8ZL3cFWlqGLKeqYt8URzCCQKFkE22KsvivahL/uvZz
	 v/DXb3ydLJmjcM3LbykulidtYsrIQWOpVRUA9VlWqTXqmqJ0wBHpxIDhtZjbg3ssy6WPa
	 N5/QgMEjftotrd8n1+DJ9M5rDnH7nyJXbjAS7vowA8W/qom2pyuL2jzJ2MxcEroN3DQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8BE1B1F000D9;
	Mon, 28 Dec 2026 04:15:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798431346;
	bh=DdGtfbfeyWSn9kCJiCqaku3zxzP0o+D/Vm7081GSkxs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Vn6y8Sqt0H+6tXVtc7BTveeRJv3liCVbc4JhNEVBikQPNefCPCnULVWwYYcC6X0Xy
	 bEExSQh46K8008YxYa1ayc6/fLAsVGOBHA+WLMmqkwuTZeUSS8H7D93CaIntVxLOux
	 NE5ihKD62kM+Ya93ItLXrXYZ3ZCQ0QR7AdQPXc4FUIM5iInBepOCW2MiRC9BGVPO1y
	 BNBHkd8vTPY1MdwipG1z8fYyddMUF9KlOXnyuH1uhZE4dN9Y/LZ/z5q6XnuQQ4ckWB
	 IC+x1r8IEk46YHfoJ7hEspJhQux9JC0tNCiiRt5bKpKjE0tbGjMUWlYBTS2gyNlfbs
	 mv/C8xcj+P5Eg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 186CD58275;
	Mon, 28 Dec 2026 04:15:45 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Subject: [PATCH mt76 0/3] wifi: mt76: fix the per-band LEDs of mt7996
Date: Mon, 28 Dec 2026 05:15:34 +0100
Message-Id: <20261228-b4-mt7996-leds-v1-0-7d7a60b68ab3@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBBFr1Jm7WAbJNN4FXGRSUYb0SiZKkLp3
 U3q8j3e/wuolCQKx26BIp+k6ZkrDLsOwuTzVTDFymB6YwdjRuQDPmZyzuJdoqIjonHwPbEhqKN
 XkUv6bocnqKGF89/qm28S5vbVOvYqyMXnMDWVOe63el1/xLO6+5MAAAA=
X-Change-ID: 20261228-b4-mt7996-leds-977781a07b27
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, Petr Wozniak <petr.wozniak@gmail.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798431344; l=2575;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=ju+hgAW31mKjYeAvXCMW+cG44odN9gxYY1bYnzxbpJA=;
 b=LItgATvraa36Uqiv3iEXOLa+tFjnnTNpq9G2ln6/56TL5VSO+wDmytgsban/nnjrcPArUacQ6
 FNAHOoDSI8LCwqwG5G/HG9ckL/Xm2BaLT+0mTIDjC4tikRFqWtV6h3r
X-Developer-Key: i=achterin@gmail.com; a=ed25519;
 pk=9L4CrZCPWHcNu/C6ylT1u733Wn02NIbhnh/RsIJjeW4=
X-Endpoint-Received: by B4 Relay for achterin@gmail.com/20261228 with
 auth_id=2023
X-Original-From: Christoph Krapp <achterin@gmail.com>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: achterin@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since mt7996 uses a single wiphy for all bands, only the 2.4 GHz LED is
registered, and it stays lit when 2.4 GHz is disabled while another band is
up.

Patch 1 turns off the LED of a stopped band. It does not depend on the
other two.
Patch 2 registers the LEDs of all bands sharing a wiphy together.
Patch 3 sets the LED callbacks for every band. It is patch 2 of Petr
Wozniak's series [1], unchanged.

This replaces Petr's series. Its first patch also changes devices with one
wiphy per band, such as mt7915 with DBDC: the LED of the second band gets
the trigger of the first one. Its second patch leaves the LEDs of the
additional bands registered when the driver is unloaded or the probe fails,
which leads to a use-after-free. I reproduced both in QEMU with a small
fake driver on top of the mt76 core.

The LEDs of the additional bands are named like the hwmon and cooling
devices of mt7996, e.g. mt76-phy0.1. The LED of the first band keeps its
name, so that existing configurations continue to work. I am open to other
names.

Tested on an ASUS RT-BE59 (MT7991AV, PCI ID 14c3:7992) with 2.4 and 5 GHz,
using the mt76 driver from this tree (238127baf887) on OpenWrt's 6.18
kernel and mac80211, with small changes to make it build and load there:

  bands up     2.4 GHz LED    5 GHz LED
  both         on             on
  5 GHz        off            on
  2.4 GHz      on             off

Unloading the driver with both LEDs registered left no LED behind and gave
no KASAN report.

Three bands on one wiphy, one wiphy per band, led-active-low and the error
paths were only tested in QEMU with the fake driver.

I noticed the problem while testing the LEDs of my OpenWrt port for this
device. I used an LLM (Claude) to find the causes and write patches 1 and
2, reviewed them and tested them as described above.

[1] https://lore.kernel.org/linux-wireless/20260714102615.2943-1-petr.wozniak@gmail.com/

---
Christoph Krapp (2):
      wifi: mt76: mt7996: turn off the LED of a stopped band
      wifi: mt76: register the LEDs of all bands sharing a wiphy together

Petr Wozniak (1):
      wifi: mt76: mt7996: register a LED classdev for every band

 drivers/net/wireless/mediatek/mt76/mac80211.c    | 73 ++++++++++++++++++------
 drivers/net/wireless/mediatek/mt76/mt7996/init.c | 29 ++++++++--
 2 files changed, 80 insertions(+), 22 deletions(-)
---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261228-b4-mt7996-leds-977781a07b27

Best regards,
--  
Christoph Krapp <achterin@gmail.com>




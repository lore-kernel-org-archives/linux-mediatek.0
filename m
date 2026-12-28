Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AEE606A68B
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 02:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CbO/FoFR;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=GUHvLZd2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8h7W3vBsE9MuZTAMRSThQbkCoCoWuMK/0nVwFpfDnsg=; b=CbO/FoFRxKFuqB9YhUlX9n8CGW
	rFMWxswCD+961kyXWQ8dCM3kzOgqTJcnw1Dvf+aV79/wgq459s5Hmxb7lpxRXaJDkmoxvHaV3qs6u
	/CZaNiS36B+1j91eg5NIMA/f8gjHjYO+10m4w3+uRLSysUsvIzHfGwlPiVqjzCavL7058Vw827PE8
	rbyZSCWJ43TGN5gefU1Nl/ftnkn3Yd+f1nZDwD7HMesEqFHp3+Dxd++qQMAk8jlfkVanaw3Y7tUEV
	tMu6lexoP4pYl9H08IA6P1h0IL+WI1AX21qWB92fzDcwyA6MtQk+a5t1QqFPZFpAV6c0lqhkCdC3C
	nS5qrFqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0eC-00000001THP-32WD;
	Mon, 28 Dec 2026 02:39:40 +0000
Received: from out-20.mta0.migadu.com ([2001:41d0:1004:224b::14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0e9-00000001TFm-1O6u
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 02:39:39 +0000
X-Envelope-To: linux-mediatek@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=8tU2UkykrDIzAsa2bjhd0qd7G+ryRgrsNJ+v5MlxcSA=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798425573; v=1; x=1799030373;
 b=GUHvLZd2f0L8Llg1cPzwJRUxsOXOzY2iZQqHyFMr1sE9G8BuISBs+W8NW/lpMicB6k0DGiah
 bdUDbwhWzssnDH1/geXCLC4Aa3ZFRdrR2sP0/p17IvCEJ9MnvYbXs8IEm6nwEhYVzfCSKEmYfQb
 HXrJjx5PhN2kz/YVL7MZB8yw6/FJgRfb5y4ezvHa95i97iygypsZU4ixu3UmuvpWQMvSO9QmERa
 WWLtI6oX8tGkhjAsvu+FQvIeZj9vaMsNcMwA8hQLKspKIbbHSJDPVgJqXINwO6ETJim1b8TfXlx
 l/F0wIEuNKxp47nJEj+1zylBqAVGbmieyMa5YDhcVzdDQ==
X-Envelope-To: linux-mediatek@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 0f56a1bb7da4065a;
	Mon, 28 Dec 2026 02:39:33 +0000
X-Mizu-Trace-ID: 0f56a1bb7da4065a
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Deren Wu <deren.wu@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	JB Tsai <jb.tsai@mediatek.com>,
	Zhi-Jun You <hujy652@gmail.com>,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: [PATCH mt76 v2 0/2] wifi: mt76: mt7925: fix throughput with firmware 20261126
Date: Sun, 27 Dec 2026 19:39:21 -0700
Message-ID: <20261228023923.88006-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_183937_727058_C3EF2903 
X-CRM114-Status: UNSURE (   6.78  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MT7925 is slow with firmware 20261126, the one now in linux-firmware
[1]. It does block ack by itself and the driver doesn't know.

Patch 1 stops the driver doing the same job twice. Patch 2 puts
received frames back in order.

Download in Mbit/s:

                                 without          with
  Netgear A9000, USB 2, 5 GHz    156, 170         265, 266
  Netgear A9000, USB 3, 5 GHz    587, 603, 603    815, 825
  MT7925, PCIe, 5 GHz            360, 384, 407    723, 788, 798, 808
  MT7925, PCIe, 2.4 GHz          40, 91           300
  MT7925, PCIe, MLO 5 + 6 GHz    225, 575         970

Upload is still slow for the first few seconds after connecting.
Firmware 20260813 works as before.

Changes since v1 [2]:
- also check for it at start-up, as Zhi-Jun suggested. That gets rid
  of the one second stalls right after the first connection.
- rebased, numbers updated

[1] https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/?id=15110556531baf9ce28f4f187a4d29d0c3dfa081
[2] https://lore.kernel.org/linux-wireless/20261204020518.10166-1-lucid_duck@justthetip.ca/

Devin Wittmayer (2):
  wifi: mt76: mt7925: let the firmware handle TX block ack
  wifi: mt76: mt7925: reorder RX frames for firmware block ack sessions

 .../wireless/mediatek/mt76/mt76_connac_mcu.h  |  2 +
 .../net/wireless/mediatek/mt76/mt7925/init.c  |  2 +
 .../net/wireless/mediatek/mt76/mt7925/mac.c   | 10 +-
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 98 +++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   | 26 +++++
 .../wireless/mediatek/mt76/mt7925/mt7925.h    |  1 +
 .../net/wireless/mediatek/mt76/mt7925/pci.c   |  2 +
 .../net/wireless/mediatek/mt76/mt7925/usb.c   |  2 +
 drivers/net/wireless/mediatek/mt76/mt792x.h   |  4 +
 9 files changed, 143 insertions(+), 4 deletions(-)


base-commit: 238127baf88779c7d6c4656baca0882affd8276d
-- 
2.56.1



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A912606A322
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 02:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4NosFlFp;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=iFZZ3+eI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gkZwuCpYW+PKMYh06so2wTN16p/7x5nruDaB9wjIzcc=; b=4NosFlFp4HgkLl96XYXz0XTWNt
	NKfjsVECn/zdyr90mLXIOU1lRUbDZu+wY8otFiiNC/u14bI+jw0eZz4joY1BZVpp6goy1rUsBQeyM
	FYfGM6UBDNwpAaSpI5ePWsaTKnPA8JU09JWOM+3rtvuU0PrGnjvBBAjOhB3hL8vuHQ6S4wRC3bVXa
	zpO/WfYEMmIcZqmT2lzZgeLCpt4pBIRTfYbFTlxAyWh/I/Ci74gnqv3G6a6nHDevYFpLysFIXbg8j
	DxbwtPvFrODNcyfPFBKIY7TJaF1RmooAKqFOS2sjYvzQlrYXt+pv3wv+7xgoyS4I+gMEB6ws/V/fx
	NYVQSqvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIgJ-0000000GOUR-2vLp;
	Fri, 04 Dec 2026 02:05:51 +0000
Received: from out-46.mta1.migadu.com ([2001:41d0:203:375::2e] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIgE-0000000GOTB-17oY
	for linux-mediatek@lists.infradead.org;
	Fri, 04 Dec 2026 02:05:49 +0000
X-Envelope-To: linux-mediatek@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=KlMbsEvqbbJRXypJVvA6gJVcgeqWEAy7elOMDgf3tWc=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796349939; v=1; x=1796954739;
 b=iFZZ3+eIB1vq9hZ0j/1n0mOMGryXiaNxs/bQppZDhcwr0EupzW6iPhi+q0PMH65weuwrhaTD
 9mvGoYPjkVd0JUxfJJDAgPwAG4DE3lGnycLgbKjLKZuDZol3EqbKbjoD75aw6irTuaMGbYghggk
 s1YF7jqjEz9UXJ+m31Jf2m8xuwUx3a5XBubbUCrmm76Uvn/mCFdAUhyBYEomlDX2HZ69dyA+dm6
 RfnEwnnx6rVyg5gqxF568ZKHk1jGWq+JwcV9GSGROPrA8wpG+PU5PA/aRXXY+RcgwPrGh13scih
 ZjjeuhyZ6x8q0WGjeVpze/2WJ2vHpqUP2xaSzHwYanXMQ==
X-Envelope-To: linux-mediatek@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 3938d0ba9836718d;
	Fri, 04 Dec 2026 02:05:30 +0000
X-Mizu-Trace-ID: 3938d0ba9836718d
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Deren Wu <deren.wu@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	JB Tsai <jb.tsai@mediatek.com>,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: [PATCH wireless 0/2] wifi: mt76: mt7925: fix throughput with firmware 20261126
Date: Thu,  3 Dec 2026 19:05:16 -0700
Message-ID: <20261204020518.10166-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_180548_362672_50B05019 
X-CRM114-Status: UNSURE (   8.78  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MT7925 firmware 20261126, now in linux-firmware [1], handles block
ack sessions itself and reports them with a new event the driver
ignores. Throughput dips every 15 seconds, and download drops.

Patch 1 stops the driver starting block ack sessions of its own.
Patch 2 sets up receive reordering from the new event. Firmware
20260813 and 20261016 never send it, so nothing changes for them.

Netgear A9000, USB 2, 5 GHz download in Mbit/s:

                      20261016    20261126
  without patches       268         150
  with patches          274       266, 271

USB 3, PCIe, 2.4 GHz, 6 GHz and AP mode show the dips too, and the
patches remove them. With the patches, upload is slow for the first
few seconds after connecting.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/?id=15110556531baf9ce28f4f187a4d29d0c3dfa081

Devin Wittmayer (2):
  wifi: mt76: mt7925: let the firmware handle TX block ack
  wifi: mt76: mt7925: reorder RX frames for firmware block ack sessions

 .../wireless/mediatek/mt76/mt76_connac_mcu.h  |  1 +
 .../net/wireless/mediatek/mt76/mt7925/init.c  |  2 +
 .../net/wireless/mediatek/mt76/mt7925/mac.c   | 10 +-
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 94 +++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   | 26 +++++
 .../wireless/mediatek/mt76/mt7925/mt7925.h    |  1 +
 .../net/wireless/mediatek/mt76/mt7925/pci.c   |  2 +
 .../net/wireless/mediatek/mt76/mt7925/usb.c   |  5 +-
 drivers/net/wireless/mediatek/mt76/mt792x.h   |  4 +
 9 files changed, 140 insertions(+), 5 deletions(-)


base-commit: e9870f87c430214438866c8266e143c940c6a15e
-- 
2.56.1



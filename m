Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A54606A68A
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 21:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kb887Zra;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F46LgOid
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D2jaMX9Wymq1vK+N7IScOhQj4P9SJ2wktjdPM0ahvjk=; b=kb887ZradbdgwWoyRdpK/4zOHg
	KXBdXjFygvhNkSExtydGs5t8uGGlxXN+z1HjcVB6orb6eipbPsqXNw272b3dy0byyEvQscFltI68+
	JffXQmgp0us5ghRr5vdQBGRvPa8cZX2OdtX1vYWVOgpq09sGBG6gVdab1Rv9DmJ0HOmmX09M+n5ZF
	FIdoTv8Mb4Lief7I5SlwOOdjUY3ubRgeNho8JPY5OR4at3J6Ojpln01SD20gJG15LHsZzVlGMwetV
	QP8MH0v/NBADJ92vFiqvv3wR+vCmb3X1tuO1feEG65hvX5wqgrodsGQpMDFh3e3G99SFgcyNGitLS
	ZU9VTR5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbljv-0000000GhLO-3Hqv;
	Thu, 10 Dec 2026 21:31:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbljo-0000000GhGz-2g23;
	Thu, 10 Dec 2026 21:31:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2E79345079;
	Thu, 10 Dec 2026 21:31:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796938300;
	b=xqJUjgVDpkIUbdb8m+WeDG6On0bUx7+ePSEcA02ndH7xIUNID/jTQwSnhmcafbrfWTya
	 vcM9OarlzlWTdriuRRlojg8EOPDGlLR3u4cjx7Mec2s6y3vMx/HKEC3Nznp10FY4sFw5K
	 40+4OcBB58D+lq1pWpjhphoJ45zoLJGEC0Kzs+Mbk/Iuekm/RQ/PK7Kw7AQvi9KzheKHz
	 yqzJ2/ec44gu62l2D46KKVti3L2U8fFAPp0WRQjyXhMT8unoSfHXlzA4gAdu4g198k8oV
	 Rz4UhSCTh3P74oWJHJfISoOHbnG1jOAIvdAH389V5idFVNXMN242l/0rfX9lMEQnPkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796938300;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D2jaMX9Wymq1vK+N7IScOhQj4P9SJ2wktjdPM0ahvjk=;
	b=M9GppfuAp9U7QgrUI08iGeHbfXGW0h9XENr+1by+eyxCHQiguV6Ylv13KLm5xjPTt826
	 iENIkQ0VljNpUTGsLYGdvq6bE12+S4dJFmXCMkNH8qA44WCPTVDYfcV+lHfJJzCwV1Szo
	 hRkTZ4A758e5PGC3MlXf+b5x3zNDBVxsOhXBQ121j5q7nbqjOMOHs/MJTkxvJ1a0sDve/
	 yVmHEe5p7IBnb04fisxZybreiy4qFw1f4zDe4zdZgovkHvq9KZk+4lAYrH6FxdwiKfRs4
	 2xVLqLf/U2ZNKhSMsyckCsfM89bbRz1a0VHgGAvK5aA0cABXGKnSwW4XYYUuJDNo9dQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7277E1F0092B;
	Thu, 10 Dec 2026 21:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938300;
	bh=D2jaMX9Wymq1vK+N7IScOhQj4P9SJ2wktjdPM0ahvjk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F46LgOidvxNarRBnKyrTxAbYV7rTr91phnw/YbGULHBpLIrZtezas9I+Ig60+qaMR
	 v2SsXrjPKBgqwOJ4D0zsnT7Zc7zcnVx1yFnwe+YMMMHf3F/hmfZwq+d1E14T6kKGrV
	 Qr8EHN20/eO6kNW8JD7inzFjEVZRzhyQWN8uE7hNuw5ZAjHnrL7ENL6GhYLi2SlCA3
	 3m70duyymSU9Zex+7WIajSQRUz4x7yqFn/hako20XqIzqEfNYLN6L07Km+FHKkJ4e+
	 Yi3k4KC7lVEtSlcDgB9zdiBOfKxIdOJojYXENp3qFmEfWlVQcYwqxUx0T2qwoGM6Es
	 J2B8+rCOnSKeg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F01315230E;
	Thu, 10 Dec 2026 21:31:38 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 16:31:38 -0500
Subject: [PATCH wireless-next 1/2] wifi: mt76: mt792x: log rx resume and
 DMA init failures in USB chip reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-disp-69ab6138-v1-1-a572347f8b6f@proton.me>
References: <20261210-b4-disp-69ab6138-v1-0-a572347f8b6f@proton.me>
In-Reply-To: <20261210-b4-disp-69ab6138-v1-0-a572347f8b6f@proton.me>
To: Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-kernel@vger.kernel.org, Matthias Brugger <matthias.bgg@gmail.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, linux-wireless@vger.kernel.org, 
 Sean Wang <sean.wang@mediatek.com>, linux-mediatek@lists.infradead.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796938297; l=3188;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=zBneqaHaz90/RYNQXFqw6E5KjnCBDf1yCdVpf7o+gd4=;
 b=dtDIc/EuD1cbr5mzerY6r2Bh8HQjN8YI0om/AC0/mxG27PfOLJxb7AaQINvYDncLgdSnhjEwc
 YYrKwHYbISHDpZrTC8oKK7UrXsR0qxhk/ag1WQaxK/R7eZGwBLBgMzM
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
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
Reply-To: hexlabsecurity@proton.me
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bryam Vargas <hexlabsecurity@proton.me>

mt7921u_mac_reset() and mt7925u_mac_reset() return just the error code
of the step that failed. When the rx resume or the DMA init fails, no
line names the step. The reset work prints "chip reset failed", but
only if all ten attempts fail.

Print the step and the error code for those two steps.

Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Notes:
    Both lines were seen on the model from the cover letter. With rx DMA
    held busy, every attempt prints "chip reset: DMA init failed: -110":
    240 lines in 89 s, ten per round of the reset work. The existing
    "Timeout for power on" line also prints once per attempt.
    When one usb_submit_urb() in the rx resume is made to fail with -ENOMEM
    (dummy_hcd module parameter), that attempt prints
    "chip reset: rx resume failed: -12". The next attempt completes. The
    kthread_park() warning from the cover letter shows up in this test,
    before and after. Before, neither test has a line that names the step.
    By inspection, some other failures in the chip reset still print
    nothing: a failed bulk send of an MCU command, and a failure in
    mt792xu_wfsys_reset(), whose result the chip reset does not check.
---
 drivers/net/wireless/mediatek/mt76/mt7921/usb.c | 10 ++++++++--
 drivers/net/wireless/mediatek/mt76/mt7925/usb.c | 10 ++++++++--
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/usb.c b/drivers/net/wireless/mediatek/mt76/mt7921/usb.c
index 90b9bdf15e9a..8adfd4acae31 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/usb.c
@@ -110,16 +110,22 @@ static int mt7921u_mac_reset(struct mt792x_dev *dev)
 
 	clear_bit(MT76_MCU_RESET, &dev->mphy.state);
 	err = mt76u_resume_rx(&dev->mt76);
-	if (err)
+	if (err) {
+		dev_err(dev->mt76.dev, "chip reset: rx resume failed: %d\n",
+			err);
 		goto out;
+	}
 
 	err = mt792xu_mcu_power_on(dev);
 	if (err)
 		goto out;
 
 	err = mt792xu_dma_init(dev, false);
-	if (err)
+	if (err) {
+		dev_err(dev->mt76.dev, "chip reset: DMA init failed: %d\n",
+			err);
 		goto out;
+	}
 
 	mt76_wr(dev, MT_SWDEF_MODE, MT_SWDEF_NORMAL_MODE);
 	mt76_set(dev, MT_UDMA_TX_QSEL, MT_FW_DL_EN);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
index b1f6ef35fffb..05542147b2d9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
@@ -104,16 +104,22 @@ static int mt7925u_mac_reset(struct mt792x_dev *dev)
 
 	clear_bit(MT76_MCU_RESET, &dev->mphy.state);
 	err = mt76u_resume_rx(&dev->mt76);
-	if (err)
+	if (err) {
+		dev_err(dev->mt76.dev, "chip reset: rx resume failed: %d\n",
+			err);
 		goto out;
+	}
 
 	err = mt792xu_mcu_power_on(dev);
 	if (err)
 		goto out;
 
 	err = mt792xu_dma_init(dev, false);
-	if (err)
+	if (err) {
+		dev_err(dev->mt76.dev, "chip reset: DMA init failed: %d\n",
+			err);
 		goto out;
+	}
 
 	mt76_wr(dev, MT_SWDEF_MODE, MT_SWDEF_NORMAL_MODE);
 	mt76_set(dev, MT_UDMA_TX_QSEL, MT_FW_DL_EN);

-- 
2.56.1




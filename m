Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F122606A33A
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 15:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E56G8+zJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnzFX6dv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Gi22q8vvqR//hGU7lAWb+ZwDaRw7Yf4aoNWIdhRMBM0=; b=E56G8+zJB4kO6UFLtQ+icmR7mt
	ug+4gjovjQXwUdH1QOEajgnJ/larFIwzeMJnw4yy7EDDBtdp5MJFixLnDd/DnB9yyfsAeLVVcvP3Q
	pyImTCCY7U6bYbVEO1vfbPICuA7ch5KhNUCY2sQHdM2/4XWHrTpTl0bbEod10a3KzYcuVWalhZyfr
	sbQbYtjqYitPtfwTtwlAs93f2j6cRybmvpe2EA24M9fS9HNGF44moBE9RwA/ZLO7BXCWvQPLbGY5k
	+kohpJF5t/qLynftUIC425DSNkzMMWdZRLBPhBu3VHMAcwLQgP+JARlBC4/yw156MNYtUk0EWZooE
	r+BCAnCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaxv-00000006IZu-0yA4;
	Mon, 07 Dec 2026 15:49:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaxt-00000006IZE-47PU;
	Mon, 07 Dec 2026 15:49:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B7EB4407C2;
	Mon,  7 Dec 2026 15:49:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D76E81F00936;
	Mon,  7 Dec 2026 15:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658561;
	bh=Gi22q8vvqR//hGU7lAWb+ZwDaRw7Yf4aoNWIdhRMBM0=;
	h=From:To:Cc:Subject:Date;
	b=VnzFX6dveMXwrwA6pFdCZL6okAf8dBhH44HxTo1rxXD0aYMekTCYN/i8WFuiAXl1f
	 0iqVwIdFskpMGU/H/l4RUA4mTKO0dPKCJAUcGdb41vpLtp/0C8kKbRDq+swe+PifMh
	 E0iYKB3tZh+UaOvcKu4FNrFumrtInGZE/YKXiiSquuR1tLsdrxUHzkgdP+zd+jU6Ls
	 IUHGpudJOeB5oVFHTZHhKuBO6yqpi2A/j2Cxw8/txCWGgWn3pE+qg1le7hgp2q37zR
	 wgrQ8/jwbiiOUTMTXApnC0n/cIs958LR/kXuk3j2YISfPYOB3jF0XNJKk4t3v+R/1N
	 K3q/Iqf2arBug==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Alexander Aring <alex.aring@gmail.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
	Chris Lu <chris.lu@mediatek.com>,
	Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Ho-Jeong An <tedd.an@intel.com>,
	Johan Hedberg <johan.hedberg@intel.com>,
	Jukka Rissanen <jukka.rissanen@linux.intel.com>,
	Kiran K <kiran.k@intel.com>,
	linux-arm-msm@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Ohad Ben-Cohen <ohad@bencohen.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
Subject: [PATCH 00/10] Bluetooth: Fix 10 critical and high bugs across 6lowpan and HCI drivers
Date: Mon,  7 Dec 2026 15:48:21 +0000
Message-ID: <20261207154915.2417-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This series addresses ten critical and high issues across Bluetooth
6LoWPAN, btintel_pcie, btmtkuart, hci_bcm, and hci_qca, grouped by
driver.  The fixes cover skb header linearity checks, 6LoWPAN module
reference and device teardown serialisation, Intel PCIe ring index and
NULL hdev validation, MediaTek skb use-after-free, Broadcom device
lookup safety, and Qualcomm memdump work cancellation.

Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>
Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>
Cc: Alexander Aring <alex.aring@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>
Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Cc: Chris Lu <chris.lu@mediatek.com>
Cc: Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Ho-Jeong An <tedd.an@intel.com>
Cc: Johan Hedberg <johan.hedberg@intel.com>
Cc: Jukka Rissanen <jukka.rissanen@linux.intel.com>
Cc: Kiran K <kiran.k@intel.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Ohad Ben-Cohen <ohad@bencohen.org>
Cc: Sean Wang <sean.wang@mediatek.com>
Cc: Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>

Lee Jones (10):
  Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
  Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
  Bluetooth: 6lowpan: Acquire module reference before setup_netdev()
  Bluetooth: 6lowpan: Serialise device teardown with peer insertion
  Bluetooth: 6lowpan: Unlink devices without allocation in
    disconnect_devices()
  Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
  Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
  Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
  Bluetooth: hci_bcm: Avoid dereferencing freed device in
    bcm_device_exists()
  Bluetooth: hci_qca: Cancel memdump work items in qca_close()

 drivers/bluetooth/btintel_pcie.c |  39 ++++++---
 drivers/bluetooth/btmtkuart.c    |   3 +-
 drivers/bluetooth/hci_bcm.c      |  22 +++--
 drivers/bluetooth/hci_qca.c      |   2 +
 net/bluetooth/6lowpan.c          | 140 +++++++++++++++++--------------
 5 files changed, 120 insertions(+), 86 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog



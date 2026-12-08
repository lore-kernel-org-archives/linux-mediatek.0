Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFEA606A693
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 11:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3M8LDeaM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQPYCxmj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=F01vv9uiGEc52Cl3p6m+Qr/UzI+uAIbQkcenRsCBk+Q=; b=3M8LDeaM3xVzLrLk4BAt9n7rat
	T2awWtdw+9W+2cYNWpuyxFloTMjWdHTraYPKgH/eTGveO9qrozsLtvVaI9dPFVPbGIU7djHArgXNK
	9gA2+iZ9C+TzIVGlXd3KSLwU+924T2ufwzERw8PTK6s9k9j5YTK/Q1KWg06SE6fjhaV2jG3iXVwEc
	ana4oChnFgsPv72JIpuUyV7DRvSqY6QkmG5qzDv3Eh4BohaEsjzbKzO5D5Z5aiB3EIu0u2E1Y2rwh
	aScfaB+dgY+90kDyTo338883rxAel43XFy81pxdXmz68T6QrEujawtnMYorFIE86xMjBATrEDL6ve
	BrSqYUNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatoP-00000008trE-2Dfw;
	Tue, 08 Dec 2026 11:56:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatoO-00000008tqn-0oXv;
	Tue, 08 Dec 2026 11:56:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9A30C40830;
	Tue,  8 Dec 2026 11:56:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78521F00A04;
	Tue,  8 Dec 2026 11:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731007;
	bh=F01vv9uiGEc52Cl3p6m+Qr/UzI+uAIbQkcenRsCBk+Q=;
	h=From:To:Cc:Subject:Date;
	b=RQPYCxmjtt71rRVf6zFECn5IodUTCo6UNlCU5z/Z+WBztbJOzhbIW7Sxs2I00/AvP
	 QwoVg39gGtI65/3SuHc0Kx4GgCnWkExoHjujXhWxD/LZChgCZZ6tVZeo/hZkyibBHN
	 +fcTl7E3B3B0n9nDmT1bXc6JYib3Nz+kQB85jqS6zcURjcXmTL3D97+Z5UypfE1vsm
	 PMphs8VCpcpeIEHLp/VTsTHSij/YL2hpjPOSWoK3YjYIyUiwpqpDvcU7s3GqWdcxYf
	 o4bdc3K3OUF0b8Q9UnXiHV6DDQFcbYAn39/Ukb9ufJbEGE1AubCTXYLcQQUHghdOLC
	 CXNWJf8IHKjug==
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
	Arnaud Bonnet <abo@medichon.fr>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
	Chris Lu <chris.lu@mediatek.com>,
	Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Ho-Jeong An <tedd.an@intel.com>,
	Jukka Rissanen <jukka.rissanen@linux.intel.com>,
	Kiran K <kiran.k@intel.com>,
	linux-arm-msm@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Ohad Ben-Cohen <ohad@bencohen.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
Subject: [PATCH v2 0/8] Bluetooth: Fix 8 critical and high bugs across 6lowpan and HCI drivers
Date: Tue,  8 Dec 2026 11:55:51 +0000
Message-ID: <20261208115641.3436920-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

v1 => v2:
 - Rebase onto latest next-20261207 (including bluetooth-next)
 - Drop v1 patches 3 and 4 (superseded by commits ebdf7346596b and b8897792d795)
 - Update disconnect_devices() to set entry->closing and cancel notify_peers work
 - Collect Reviewed-by tag from Hans de Goede

Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>
Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>
Cc: Alexander Aring <alex.aring@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Arnaud Bonnet <abo@medichon.fr>
Cc: Bartosz Golaszewski <brgl@kernel.org>
Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Cc: Chris Lu <chris.lu@mediatek.com>
Cc: Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Ho-Jeong An <tedd.an@intel.com>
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

Lee Jones (8):
  Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
  Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
  Bluetooth: 6lowpan: Unlink devices without allocation in
    disconnect_devices()
  Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
  Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
  Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
  Bluetooth: hci_bcm: Avoid dereferencing freed device in
    bcm_device_exists()
  Bluetooth: hci_qca: Cancel memdump work items in qca_close()

 drivers/bluetooth/btintel_pcie.c | 39 +++++++++++++++--------
 drivers/bluetooth/btmtkuart.c    |  3 +-
 drivers/bluetooth/hci_bcm.c      | 22 +++++++------
 drivers/bluetooth/hci_qca.c      |  2 ++
 net/bluetooth/6lowpan.c          | 54 +++++++++++++++-----------------
 5 files changed, 68 insertions(+), 52 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog



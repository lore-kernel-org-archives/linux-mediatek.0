Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622CF606A681
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 10:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RItu5XyG;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JZbRp2Pv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NNJTN3sjWeyJCmM35Heo8CGx0zw4j9Cmk4Ku/uZUm1A=; b=RItu5XyGixSCalvLu5zWR2E/87
	Qv4QcefsbXgNO1R7rX/Lrt73FO8k29N5aVE6JfFRhspguPax7KUIwybS5ZlQC4XlzDhUz8/x7/VI9
	QuxaJbqiNo4WF7qJP3/36ML2HxkxH/URnJBwO6OHvq4pckeiUeOpUWKjsmNRNr0GyYH7WY7g+4xUQ
	cecCDU4/NfNxWdGnUFCncve99qHPue+svEL5Dv5zGqazrZl5IPjRtzZHz79YP5vgI4gJYAkQns0kh
	FJLycSHOJdVr7zFqo5MM98ixKlRxtH1aGRb5102HCnGbtyvGhC2Bx0PXHBLuMI2yoiXgB6vUINMPo
	ZOZl2Uxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbZL-0000000EbEX-0AGe;
	Thu, 10 Dec 2026 10:40:11 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbZH-0000000EbCU-2tKi;
	Thu, 10 Dec 2026 10:40:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796899205;
	bh=MzoWb0AhcfXwyMMowrIVSsLFZ4kmdWLs0UPap7kXmBU=;
	h=From:To:Cc:Subject:Date:From;
	b=JZbRp2PvC1UyY09yrXun4yiU2cPbiXvtdyqTE5Ut8YlVkkemxJjOk5Wp9iFs+/a4K
	 3ABz3FMYBDG6lmkfC1POoH9CkE9JT2HD525JI83/NhaXsnd2myW6U6Ofh73sGHPIi5
	 UV3Hj6J7DWyQRgfHlfNXnDImsFZocV+68ZUrYT9ZzScTrsh53IpDrjw2kyh3SfZJ/N
	 mfkWiT4pUH8mKgZJ+UjCMfoR2IBl8UbhpbCx0kkSksCr5fbA1K8AB+dXg0Dhnu1jM6
	 SLHw+ccwbArSvobPLUT3EY5OzX0CjWAuKkuo8CsVuDYe2YScz3TvpUrlFeKAmdQ+6c
	 CAJsbcpF9iU2Q==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 30D6517E005A;
	Thu, 10 Dec 2026 11:40:05 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: abelvesa@kernel.org
Cc: sboyd@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	nfraprado@collabora.com,
	gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	kernel@collabora.com
Subject: [PATCH 0/3] MediaTek SPMI 2.0 PMIF fixes and improvements for RCS
Date: Thu, 10 Dec 2026 11:34:37 +0100
Message-ID: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_024007_891438_78B0B5E9 
X-CRM114-Status: GOOD (  11.11  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series performs a couple of fixes in the MediaTek SPMI 2.0
controller driver.

Specifically, first of all, the bank register offset for the RCS
interrupt was incorrectly calculated and would miss two interrupt
bits (which never got fired in the tested platform - so that was
caught by proof-reading the driver while doing other changes) due
to a typo (7->8);

Moreover, as MediaTek discovered, the SWINF channel was set up only
after registering the SPMI buses, producing R/W over a 0x0 register
offset, which obviously failed: this resolves a race condition that
would produce a read timeout if-and-only-if the devices register as
fast as they should (heh, just immediately after the driver probes).

As for the only improvement in this series, that converts the RCS
interrupt handling from chained to nested, which allowed to also
use threaded interrupts both in this driver and in drivers of the
devices registered on this bus, which greatly reduces the blocking
time in ISR in some specific cases (specifically, in the MT6685 clock
IC drivers, which are not yet upstreamed at this point in time).

This was tested on MT8186/88/89/95 and... of course, also on the
target platforms that can actually make use of those: MT8196/MT8894.

AngeloGioacchino Del Regno (2):
  spmi: mtk-pmif: Fix bank register offset calculation for RCS irq
  spmi: mtk-pmif: Convert RCS interrupt to threaded nested handler

Chris Chen (1):
  spmi: mtk-pmif: Set up the SWINF channel before adding the buses

 drivers/spmi/spmi-mtk-pmif.c | 63 +++++++++++++++++++++---------------
 1 file changed, 37 insertions(+), 26 deletions(-)

-- 
2.56.1



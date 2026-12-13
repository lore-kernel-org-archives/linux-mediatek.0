Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A64A606A329
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L3TnM409;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVxkD1ls
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NZxHFYwnu+cv8BJTTsUpBaIafEcTU6F0W1ssvDph1D0=; b=L3TnM409LYyGZsUrPKsLptvKSv
	GRFojHCGBXPANmzLFfB7iNQX8XyDOGWiRzssQR4nv3Gc6BXz+iwVeh7uHvqIDd+EyPv1VmX/iCv6f
	Nl/8aOjG7NaUFPjUPP6S5Xas++ZlJ1bMIVC0AiumLYhgnwQeqd1hDb6IbqrYGRCdqzh61YktSScED
	2Mu2ZBWQwv9VArykpKqgoZRnbsRlGxkbZoW9PsSNFzKP1X1Wr3XgLv15Hed812zQKMe65poN/ic7G
	2BzX25rBTAx772k6szO2D7aGYMQZJwszFvIqsopNXqEbx2iID5TtCmoVK87vO7Q6GPDIBP+VooSVQ
	GM6gn0yQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf13-000000049EX-0TKa;
	Sun, 13 Dec 2026 08:33:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf0u-0000000498j-2FJc;
	Sun, 13 Dec 2026 08:33:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EFC6560D60;
	Sun, 13 Dec 2026 08:32:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150779;
	b=05RfGLEFcSL8WKzBW0WYe8No9h+4YpayozdTU4VUJftIQ8QCZvVBwhbYi8fjJqwN9AYc
	 0i5H17J8tipnTdJqlw7m6ruWGPo2EfasAiAiGiezXfUi2X1Q/mleOQ+zzUiKIczgrxota
	 sM4TXUGhgsh3scvATHTUL4TKjFLupzTGoTENkZmwskk67WQVasuh9qfrPhyB0AwxFtT+i
	 kuBNaIigt7tdbKpVlvS9OkyBPXdUK1rWgiTBbbss6sgNgU9RRsKTfUJbAoCNUDdkNV7Dg
	 +OzLwaRzGvVlE5zUCNkA6nInYpY0jamOgECMMw18p97hKfm/K3YwcSxUtaePhMhAAbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150779;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=NZxHFYwnu+cv8BJTTsUpBaIafEcTU6F0W1ssvDph1D0=;
	b=iYhEP5GEO74Q3TpSFznQYh+vSI8JBDGdZm8wWHsVrVDVJG13w1hlix3h0xkw96wCTklp
	 VYV4UuccA1BgTMAo1qigB6qg4s34ehQ/P7pVtCAWdhug27oPP87vJaP0q13Qd8N0zwvRF
	 1oNCXqrOkSys9UJ9FYnijWwsDjz/HaakrlqA5DlS03NsG9/5/QRKIIeikuRggyihA6sxO
	 lT1iw5IXndbG8Iur8YSPpndGqhTMsrlsuyG9JwGHv3KpKTTEDp6ng8cIxCNDzhCHFg5ET
	 bdE3Usz819lr8jhc6EDL1MqkMFhLHaH1Wg2i5ztixNaOx6X2bVvnWafAcdDf7CxCUxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C181A1F0156B;
	Sun, 13 Dec 2026 08:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150779;
	bh=NZxHFYwnu+cv8BJTTsUpBaIafEcTU6F0W1ssvDph1D0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MVxkD1lswpwxdTgAkFWi4E5BzmwBwlXi41tpbhcgfpPWp3kfPoyzRAzAgZ1Nzem9E
	 fawTrJAIT4JDMercG0OCOwRtndCSFWShynZGVRDt1k9OhXoZqHTAZn6buEb+ztBT1S
	 GEm0pdwO/a/GBloTAZFK4inAqdyDKneFSJxXHB/4v5LAZwB1JDS97MPsVdufcW93NG
	 DUWSivC+M6X74z349QTpmiOlFTKQsbJ97168DBn9eQrNWSet66zFXvddA20UiFopMJ
	 G9QAlP4wPA3dzcew3BnvKAjRGR+8QSjf1bGtxXPMLSbyc1Xrgtq1zX48eYm9G8LPkT
	 RMjoXcKwRViMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4F9CE53277;
	Sun, 13 Dec 2026 08:32:58 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/4] iio: adc: mt6359-auxadc: MT6363/MT6373 VIN and
 temperature fixes
Date: Sun, 13 Dec 2026 14:02:56 +0530
Message-Id: <20261213-aries-auxadc-fixes-v1-0-36cddec191d3@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSw6CMBAG4Ks0s7YJLdoQr2JcjJ1BhkU1LZAmD
 Xd3wOWX/9GgcBYucDcNMm9S5JMU7mIgTpjebIXU4DsfnHe9xaNuca1I0Y5SFTQyRrpdh0A96PC
 b+Qx093j+XdbXzHE5nmDff9DR+F52AAAA
X-Change-ID: 20261213-aries-auxadc-fixes-dfeacd5486d3
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>, 
 Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150777; l=1273;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=/dQznxTGN90KmTr+fxjew+65LLPB0TfAkEYJ6VSx598=;
 b=q8GMH5m0dmJtVobyYx7fWprWFTxprl1wfB86arIjti1OsApgK3pseqqULan8d3MGyZGUEQlw8
 TjUrVA+bdASBdRtBUUMOY4NHFyhjrA7j+h9hRtP2E57vhnGgFizNeY5
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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

Fixes for the MT6363 and MT6373 AUXADC support, found while reading the
board NTCs of the OnePlus Pad (MediaTek MT6983):
- the VIN input select register is missing from the register table, so
  reading a VIN channel writes to register 0 of the PMIC;
- the VIN result is read from the wrong register;
- the MT6373 buck temperatures are read at the MT6363 offsets;
- the VIN pull-up stays connected when a conversion fails.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (4):
      iio: adc: mt6359-auxadc: Fix the MT6363 VIN input select register
      iio: adc: mt6359-auxadc: Fix the MT6363 and MT6373 VIN result register
      iio: adc: mt6359-auxadc: Fix the MT6373 buck temperature registers
      iio: adc: mt6359-auxadc: Disconnect the VIN pull-up on errors

 drivers/iio/adc/mt6359-auxadc.c | 49 +++++++++++++++++++++--------------------
 1 file changed, 25 insertions(+), 24 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-auxadc-fixes-dfeacd5486d3

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>




Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840D3606A337
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 00:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dmN7/lBd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8W0mb9B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:Reply-To:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=h/rdE/9MOs3uvKw5k8YrehfAGVv6mWV6Mz37EmKnU7Y=; b=dmN7/lBdSet84Sb97X9rKFfc/4
	X+mOuktxGdBArwgB0y3odJTE8AmvdpAb7fcm1in31A4/TXG2/AHPGkUtnnngHboU8QMpon6r05jhM
	cs0QMppTQypIId0epnq+1aULO5/mJtkNyzBcKTQdMaiNKeewz7ipPEIrXg0J/YlDLuVaxJDDai93u
	QuGqEOJIACeQAD2OWKwrLc0P977bHfVXzKhwE8w5T7Mtlm631feZbxGa0o4r68IE3RfhYtUHIIxjX
	b0X6pFm1SFMYSD0TSzok99uvYgs5qwoSmDLJGqLiGilLHfvBqKlgb02mfPr9LGJ0SFBgvLMM7TZAn
	1EISn0Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdG9m-00000009HtM-2A2R;
	Tue, 15 Dec 2026 00:12:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdG9k-00000009HrL-3Dje;
	Tue, 15 Dec 2026 00:12:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CDCD060CBA;
	Tue, 15 Dec 2026 00:12:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797293555;
	b=NVOl/pJpf0jvMkX/dh0FUJJxEqsS/s43/piTslYxSxGESN9JFDx/PAsrlOieGNPsKLZD
	 DjVI38cRxBbkCF/MGYUbblXqhrGSrSkprhcPVrrKLdFjUgsyYePL70g/bDoU6Djmik/NH
	 oAKSeiI6vEBoGyD4R2P8kBIeYutXMojhj9TFgXy0k9TwxQUAdTkI8j4JgkfnyIhIu8hHF
	 xHfFC/zQjrMqyKs+v6dxespqaNdOBwgwUgurodr5QshuWGx5DgE89SpTZrTMWIo1A1WqB
	 311PdpTnkmODLtTRISyFIAMMWiuEgYJsn0ngD2ESFVgoxTL3tQqL+FiLo8f/c86odbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797293555;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=h/rdE/9MOs3uvKw5k8YrehfAGVv6mWV6Mz37EmKnU7Y=;
	b=KflpmsaaCyzwspMX1d88XHmR0hIPu12PqgufaG3Q3UJGikxuHFHljUOSYpXjKvx7mC3Y
	 5uoy7Cmn6YcBcWoO30Yy0dNwXki1TZgVHEP+qcaaJM8F3CKuANAMi9XnHCnY9g7NvpWRL
	 TgCMnNAQGD5KY5j1FINz58vV/yvaQyhgaFUsfFEOdBTPG4l64/rhdEZ2pFpfZ4sRCN5qx
	 Fx8txjvgOlgjvm5vugev1WMbD44dA7IjdAL/vtDa8q5O3iVWE69dKyHx1MeYtRb4oDZYm
	 KSAQGL1wcUjwK+qAK0SFSGcP0H4Wtbh3JWK5HB64QNPEaJD4KWhekGHuE/dnmlll4cw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D165B1F00936;
	Tue, 15 Dec 2026 00:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293555;
	bh=h/rdE/9MOs3uvKw5k8YrehfAGVv6mWV6Mz37EmKnU7Y=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=F8W0mb9B37AtdcPxX/zzcg4QUVK0PKpgwUwBrN6MMqjuhmgm5Kc6WkcqcLLFFGGAy
	 Jwm9HB4fUvYzTm/ezB+vW9NakwZcLbDDl1LlzCmKirXylx1XKMVvR44aZStthh5qt8
	 o7CrU2uZvCBi/D8MP5Yhj686EsExzAW/fMG4qFKrAMXckqV2/PEov80lD1cPwFpBzn
	 ltAMO+eEzfBi6JOtP3VF5CxZB76NJl5X4YdvBvuQIvkufxQj+u0bZ0Gx1B7ZMP1ZQI
	 BZh1qdoWp4ecf0qD2OtCV96IWADYYQU2QdsOwDbl7FJ3jV3R+/MexFRf1UocuhSINN
	 Wm7S0Mx5oLegA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BCEC53E26;
	Tue, 15 Dec 2026 00:12:34 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH net 0/3] net: ethernet: mtk_eth_soc: balance resources on
 open and probe failures
Date: Tue, 15 Dec 2026 00:12:30 +0000
Message-Id: <20261215-mtk-eth-resource-fixes-v1-0-e5e84e87f940@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBQE0KuUWfvBhFKLVxEXTZzYr5hKkopQe
 nfTupw3wyzITMqMc7Mg8aNZp1iDOTR4Jwb97t0FkQXXP+bZPehLZaCKH4d4p+htA3u0nbGmlVd
 5CssodT7NyVP2KwltTzcEZ9mfsK4/+OiPQH8AAAA=
X-Change-ID: 20261214-mtk-eth-resource-fixes-f48ebafb2e87
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Russell King <linux@armlinux.org.uk>, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797293553; l=1262;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=lKrpae04TDeciGX6A6ajjyd7HzHcG3rITB5WZbv1WSc=;
 b=fzJsU3vQPPbr0S2KJ3+r2BgoC86TmIdNgzVRqb4oUDaWpBdOK1/OwkpCIedGXh2w9w000fPhM
 rXl3dJ64s6FAOZi5kF2JeJU0zeaWrKlT39gFL3JZe06SRC2VOd/eERg
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: dormancygrace@gmail.com
Cc: Stefan Roese <sr@denx.de>, =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>, linux-mediatek@lists.infradead.org, John Crispin <john@phrozen.org>, bpf@vger.kernel.org, Michael Lee <igvtee@gmail.com>, linux-arm-kernel@lists.infradead.org
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A failed open can leave DMA running or stop the shared engine under
a second MAC. Allocate DSA metadata before taking the DMA reference,
then track which MACs own a reference so a second stop is harmless.
The last patch unwinds clock and PM initialization if MT7628 reset
fails during probe.

I built the driver for MIPS, arm64 and x86. Host tests exercised
allocation failures, failed reopens with another MAC up and failed
clock and reset operations using stubs. I have not injected these
errors on multi-MAC or MT7628 hardware.

OpenAI Codex (GPT-6) helped reproduce, fix and test these issues
after independent review with Claude Opus 5.5.

---
Gleb Pesin (3):
      net: ethernet: mtk_eth_soc: allocate DSA metadata before starting DMA
      net: ethernet: mtk_eth_soc: track DMA ownership per MAC
      net: ethernet: mtk_eth_soc: disable clocks on MT7628 reset failure

 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 60 ++++++++++++++++++++---------
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  2 +
 2 files changed, 44 insertions(+), 18 deletions(-)
---
base-commit: 548a0565220f0d095aa203f03f0c84dd33f5cebc
change-id: 20261214-mtk-eth-resource-fixes-f48ebafb2e87

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>




Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAFC5606A33A
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 15:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u9Ro00Ii;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7hdgcUR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xYcc/t0zqgPqpk+61/fY4afm/F8H3SXbDGYcVApN2Iw=; b=u9Ro00IihP9RbtTnklbyXLgHxF
	YQKRnXGB89ss8tbW3rKkywgMk7J2eAHd5LS33jjpYI3okMSGAzM1blBSC+DjonwtgFwtLoi0vMnJ1
	WiJeDa/9XPzoT2TUzJkZBJGOOGEIigje+X13vLQiQM8V2xEKmum5bOW28csARO7y/WbGJ2IFHGw6K
	vDCqmXt8/7L/8dXbbNrz0zvkbqEvMl77mLQRGkmVXE1MN1JDwO+7CXfdT0jnrACq6KSwufR2vuQ/m
	Ft5QTW3V2QcaP2swtntkZ/w5mbNZK4XgD9zBypv00s/M0H30/Z3NoV3nBJsTQMIKDfAYwyEOzS0EZ
	n3WTXqlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK00-0000000CWvj-1pN4;
	Wed, 09 Dec 2026 15:54:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJzz-0000000CWuL-1BYg;
	Wed, 09 Dec 2026 15:54:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A54BA6260F;
	Wed,  9 Dec 2026 15:54:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796831670;
	b=ztK3A8dPC4vHXZaJ/32qzYc+2MG2HvUfsmegEeWPB8McWjdW3hcpoXwfPP1lUIWgAnnh
	 eyB+MrvHPYM3Q+ZJtrVmHF6syxzr9QhZQke2uxTc3xQtxsx16keXM9L9AnyVh9AN1Efot
	 2phExt9t/OdGVOLcUGDP09p5CfzVbuCa9KZesL9Nz9RAmupR/bbYluD17C7RU3uYQmizG
	 GHwbE2s65NcrguJqnnheR46CWOBruCHxD+cJQ0X5y7nP4tPO0ehYbUkiidB2DkmF+KiR7
	 fT8nDaJKFB5qv3Fv6lBdOY4fG466zWwgdDUAuUN6Zifjqt2pyIpDiUyMUsPaHYWqp4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796831670;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=xYcc/t0zqgPqpk+61/fY4afm/F8H3SXbDGYcVApN2Iw=;
	b=TAFqDucAM1Br8r9PQGLY1sqeUaz5zIXHCqPs5/c8VOm/KmwYqYW8sTaVhgGnxttQDqpQ
	 57c7YAxDHHBAfet1PIIPr0RA3SIStXOdeZSe3qgI2BCL/76MGQAk4Zn9vdIAvLtt74BcU
	 OkcszXqj/Q4tXi2oFvgxL5NBCIje1lKV8YDdPnywhdRHf0UXZKEkfoF23p3CAYqefS9nL
	 fEKTLksHdxQAsb6pYH91t7PBM2+oyI32NjN4ru4febQp4VsA6/yAJodAf9RTLCxjH9qG8
	 Jhl2x3aswDEvG5hNP3NEPJDd+LKwR0Bw1yjS5powW/10dnqqwDuRc/LiPBqm4ZvqJSw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 848571F00936;
	Wed,  9 Dec 2026 15:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831670;
	bh=xYcc/t0zqgPqpk+61/fY4afm/F8H3SXbDGYcVApN2Iw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=l7hdgcURC0Fxgw559WVWEOW1vQrMbSloNgbvOoQiEEoCzXw94jNDPHZ1qeWGt60w9
	 tAKwZlW08nUvoCRS2vlHZscysHyewnznhpz7QDaKSnIAd5sh3CSKQ1NQiZypZLSm7v
	 SXdBNYnq9A2XIPlLhQbq20cEDVJf+HpynPq0lnSWklK/7aGJy5GHMzovXuU2r1RI/o
	 gwHETbX79QBJ3Z9KPKrIhV4vYFpWk+nJtu5ZFnWJaYx8RCxjQeRShuEnapHKeNhtec
	 O0qAqpg73lFOSjqrlceA9pYeBzFxfQmls/knK/7cvDhffTmtwMOZFyf/aQiGToAEn5
	 9j3Fx5h7MyiCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DA19751A13;
	Wed,  9 Dec 2026 15:54:28 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH RFC net-next v2 0/3] net: ethernet: mtk_eth_soc: add
 support for the MT7620A/N frame engine
Date: Wed, 09 Dec 2026 15:54:24 +0000
Message-Id: <20261209-mt7620-ethernet-rfc-20261208-v2-0-e714c1853dd7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OwQ6CMBBEf4Xs2dW2QkFPJiZ+gFfjoZRFaqRoW
 wnG8O9STDx7nNnZefMGT86Qh23yBke98aazkxCLBHSj7IXQVJMGwYTkghXYhlwKhhQacpYCulr
 j71ioImfrLJW0yWCquDuqzTDXn+B42EcvPlkaApy/Af8sr6RDhMRzqTxh6ZTVTbS+uFVNOEUdP
 fwPFsON8aFzr3l9z2fKf0N7jgzTtExFxitJstpdWmVuS921cB7H8QOJWF+tGAEAAA==
X-Change-ID: 20261208-mt7620-ethernet-rfc-20261208-8a8703546e95
To: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Russell King <linux@armlinux.org.uk>
Cc: devicetree@vger.kernel.org, Ho Jie Feng <hjf3108@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796831668; l=3231;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=aqPskxeDaNdvF77r/IbVuPATb1BfjnrnbmKT80V+Q18=;
 b=s7zahL17FWnf3fUBv8S539itYdd00sAPWvJBJXN7jVWAUV086JOvk7R83fatNVcvtTyDf0R8s
 bXI+gzw0enoC0hSCPJWBXKGWjOJ7MAwZ9CCBX6VqUONN4iupolsJLY2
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
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MT7620A and MT7620N use legacy PDMA descriptors and a single MAC
connected to the integrated switch. The switch owns the MDIO bus.
This series describes the frame engine in DT, adds support to
mtk_eth_soc and exposes the twelve clear-on-read CPU GDM1 counters
through ethtool. The driver enables RX checksum offload. TX checksum
and segmentation offloads depend on the silicon revision and are
deferred, along with switch tagging and PPE support.

Feedback on the fixed internal MAC link in the binding and the split
between software interface statistics and the CPU GDM1 counters would
help shape the next revision.

The series applies to the mt7620/fe-prereqs-20261208 branch at:

  https://github.com/dormancygrace/net-next.git

That branch starts at net-next 32f501970f1d. It includes Ho Jie Feng's
PDMA index reset and clock mask fixes (patches 1 and 7 of the RT3883
series [1]), the two PDMA TX fixes posted to net [2], and three local
changes for RX checksum toggling, probe cleanup and MAC removal. Alex
Guo has posted a fix for the overlapping probe cleanup path [3].
These prerequisites are available on the branch for testing.

The driver object builds on little-endian MIPS and arm64 with W=1 and
KCFLAGS=-Werror. The MediaTek Ethernet directory also builds with W=1
under x86 allmodconfig and allyesconfig. The Ethernet binding passes
dt_binding_check and validates the WE826-T2 DTB from the integration
tree. A WE826-T2 (MT7620A rev 2 ECO 6) ran v2 with the integrated
switch and board patches. Both test ports passed IPv4 traffic in both
directions. GDM1 RX/TX packet and byte counters advanced during 100
ICMP echo exchanges. The error counters were unchanged. Traffic also
passed with RX checksumming switched off and back on. A warm restart
returned to OpenWrt with working RX and TX. The tested tree is at [4].

OpenAI Codex assisted with the driver changes, series preparation and
validation.

[1] https://patchwork.kernel.org/series/1233007/
[2] https://patchwork.kernel.org/series/1235858/
[3] https://patchwork.kernel.org/series/1234587/
[4] https://github.com/dormancygrace/net-next/commit/3850d9b9eb39d78576e4cd9c40108ea46e53f1f3

---
Changes in v2:
- Use maxItems: 1 for MT7620 reset-names. The common list already
  specifies "fe" in the first position (Conor Dooley).
- Shorten two comments and wrap the maximum RX length call to address
  the netdev checkpatch warnings.
- Link to v1: https://patch.msgid.link/20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com

---
Gleb Pesin (3):
      dt-bindings: net: mediatek,net: add the MT7620 frame engine
      net: ethernet: mtk_eth_soc: add the MT7620A/N frame engine
      net: ethernet: mtk_eth_soc: expose the MT7620 CPU GDM1 counters

 .../devicetree/bindings/net/mediatek,net.yaml      |  48 ++-
 drivers/net/ethernet/mediatek/mtk_eth_soc.c        | 346 ++++++++++++++++++++-
 drivers/net/ethernet/mediatek/mtk_eth_soc.h        |   8 +
 3 files changed, 383 insertions(+), 19 deletions(-)
---
base-commit: 16442823c8cff3db0768358c89d0f44bff5f2ea5
change-id: 20261208-mt7620-ethernet-rfc-20261208-8a8703546e95

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>




Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09645606A687
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 22:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YdJiIm5Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9RLptBE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:Reply-To:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JFlRyxBItgloN97Y43IDhCeynwowIVHrRYFNhxnCcfE=; b=YdJiIm5QRAVy8iiRHj/44pARop
	QyD2mC5C14DAXotP2Ye9ZjlwT2zy0bB4gzwzCqv7nV9DtXOOTZ1UCel9FJcG3H7ZMnd98eGULEZMG
	JD7M4XqtmW4iaCeeOuE5vdFzjHS01hf3Xh15Mfx2zzV3lVTsPfpmPfcm6Zx+mifZdQGgL2P5/FvIL
	CBQdc18+DOvXzKA2XtqWM9zJXTSAxGBqrPd5y65Kv+IBcwtHdHvfDnfOhWTt4gkilyst2xXPLQG81
	h0Si8PC2p24sGEGUvam1eyUoYEsJwHOSwErDVfoVN3nNM6crSF4fp4UUtsmc5ktVKjMuBsbOyj+ZU
	YXmB86Cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2AZ-00000006UF6-3UFc;
	Wed, 30 Dec 2026 22:29:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2AX-00000006UE6-42kE;
	Wed, 30 Dec 2026 22:29:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5D31942B90;
	Wed, 30 Dec 2026 22:29:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798669757;
	b=zgga6Erb/QOgSSL/I4WwB7/1SYc2VDrJMChGD5DhKCzKHhbZrJhu50h2DY7FfdcAQBUw
	 p+yC8UtLj+ieNL1E6Wy7UNJk/K9fqd5doWKyh0//Aun8EyAoeq7DQPiuRX7mqMGwvSFQF
	 IJ3iEMqWe3METDBmhr41ZwCLemqPGOBLDSVKBHoxJG2PdSR/AdSh1rL9mKVPh/rpYun+x
	 N+6N8Me+khm+6J8I33hFOlC+MCvzcog0nv4omsV3LndPsS7JjSnV8RFk/UpbewTeS5Gqy
	 eySYOG1//0wqif6EUHS8yRBs4ZhlWskNM8On63+53/k8dk2v58Tyo1hjxdrp5okZcvA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798669757;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=JFlRyxBItgloN97Y43IDhCeynwowIVHrRYFNhxnCcfE=;
	b=z9LpXIoXa/RyIfR89ul0bzfVSezhbUZspzYCdL1UWcKgjuEJnlfTCw+Z5xFwUDd3VKeS
	 QNQlwLfNAgiV29StLuwkLIBY+FWZtW6RV1XBoWOEzWtV/hBg+OW3TMUXreK29p56J2a4e
	 srsQ1uRzjdOK3vjWQ/UECG+eMscDRxuomlohdQSJV3AiqAGGncLqkp46tdFpBZB396pMx
	 N/hjoJLNci6UvzXESECfpV6fiJ1/2ktZ1IlxWV7sKFa6KWjb9kCub99KLEPLNkySqLsN/
	 /JvzrQOk2Nd8PlkcSL8X6BOKhIrUVD8ftoO6xFLdWPtzhNzFW8uRHWI5U8LKUCdHhRw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ACAB61F000DA;
	Wed, 30 Dec 2026 22:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798669757;
	bh=JFlRyxBItgloN97Y43IDhCeynwowIVHrRYFNhxnCcfE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=l9RLptBEQciHchOaax6X3904/65OFki9YPPyCYDq0aZ/KUBgN5PZS5A6UtORQJq2M
	 v1EYzAnwlvIF8q0UmNrzUA4PFlbFG8uEo4RLP9BCmgZIr/2HXaD8ApmI/VCrftGFuQ
	 uyxJM1eIy96kLmG7r1cgJM/hpuWbwiJMhdPz9CVti5fLPlctbCr7A9lxk+Uvm26tcj
	 kNMMGQbK1SUZTO0OWC3SxAJTst5Dr5QeOKHzZfjXztSmIZxNHV8aAd04fq8nPCdgb+
	 hcsvAmfl9GzyvNIHlyoD0er9DzTYcOBn0FScuZ51kkjGEAgTkn7F9qNOquPMPeSu+R
	 fHm8F283fSTWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0AD8D58CA4;
	Wed, 30 Dec 2026 22:29:16 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH net 0/2] net: ethernet: mtk_eth_soc: fix clock and reset
 work teardown
Date: Wed, 30 Dec 2026 22:29:13 +0000
Message-Id: <20261230-mtk-eth-reset-fixes-v1-0-6c2f84c7ce3a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWN2wrCMBBEf6Xss4tNC6X4K+JDsk7tekklG0Uo/
 XcTfZzLmVnJkBRGh2alhLeaLrEIt2tIZh8vYD0XTV3bDa7rW37kGyPPnGDIPOkHxoOEMYy9F+e
 ECvlM+AUFPFJEptPftFe4QnLdq7XgDRySjzJXa5kmFfX3fSG4ftG2fQEBK1bEoAAAAA==
X-Change-ID: 20261230-mtk-eth-reset-fixes-6cb8b83ac11c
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
 Stanislav Fomichev <sdf@fomichev.me>, Sean Wang <sean.wang@mediatek.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798669755; l=2222;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=A5DdqvA0n/hqvIb5i+e2biUYhxowTwEQEyCRg35N/F0=;
 b=aH48rqSNt51Uu3jUJxP/lTifn/7g6qkVXoWxjB3mgSAlfHi0T7mOiZplr2o/tWMSNp1TFgM8U
 usCQS7jTWpeBr3AXlDfcC2fYEhuaNN5OjjRFoy9FjZ9KoaBH+XX7lJ7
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
Cc: Stefan Roese <sr@denx.de>, =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>, linux-mediatek@lists.infradead.org, John Crispin <john@phrozen.org>, bpf@vger.kernel.org, Michael Lee <igvtee@gmail.com>, Piotr Kubik <piotr@kubik.pl>, linux-arm-kernel@lists.infradead.org
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These two fixes were patches 3 and 4 of "net: ethernet: mtk_eth_soc:
balance resources and teardown" v3. Jakub asked to send them on their
own if they do not depend on the first two patches of that series.
They do not: both apply to net without the rest and build there for
arm64 and MIPS with W=1.

Patch 1 disables the clocks again when the MT7628 reset fails in
mtk_hw_init(). Patch 2 drains the DMA monitor and the reset worker
before the netdevs are freed, in remove and in the failed-probe path.

The code is unchanged from v3. The AI review of v3 raised nothing on
these two patches. Patch 2 has a longer commit message: a note for
stable about disable_work_sync(), and what was run on hardware.

Testing: on a Zbtlink ZBT-Z8102AX (MT7981B, two MACs), with only
these two patches on net, five resets under traffic, ten unbinds
right after a reset and 50 unbind/bind cycles completed. The kernel
without the patches also completed them, so the race of patch 2 was
not reproduced and the run only shows that nothing regressed. Both
kernels still print the unbind warnings that the rest of the series
fixes. The same steps were clean with the full series. On a ZBT
WE826-T2 (MT7620A) unbind right after a TX timeout passed with the
full series. Patch 1 only affects MT7628 and was only build-tested.

The remaining six patches of that series depend on patch 2 and will
follow as v4 once these are applied.

Claude assisted with splitting these patches out of the larger series,
the commit message of patch 2 and the build tests. OpenAI Codex (GPT-6)
assisted with the original patches, as their commit messages say.

Link to v3: https://lore.kernel.org/r/20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com

---
Gleb Pesin (2):
      net: ethernet: mtk_eth_soc: disable clocks on MT7628 reset failure
      net: ethernet: mtk_eth_soc: drain reset work before teardown

 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)
---
base-commit: a522a9955927556602df5ed2d8be68cd72531f16
change-id: 20261230-mtk-eth-reset-fixes-6cb8b83ac11c

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>




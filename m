Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E229606A339
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 00:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0f391HVP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hu0bbe1C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KebKLjx8kKbKcahnZNZmUwLfLm+jIDKj+LBOmylEnW0=; b=0f391HVPTRSWWA
	+YgBjBjrxUIpczL8xQA7EG8U7al5zkFsERpXgdlarGtNVJGZKIanC89fnXaqDY5b9qEOp8f05NBEn
	wAR9szbUQuO2b6GgXB4PzzAmra+1gS4qBI0krhFg2Vq/VZa334ckPcoxgOFXdglm2fmkRhKm0ntXO
	3T1TOX4b1t8HvSlpAGI5LwuY8sd0WWU8vfTRi/jtEyiyIWlCsRreuO5+31XUlzpV1Wn8BbpLSqppW
	lPBWnGLg3rwpNjrqxwt2EXPnAY6G/sn5tVFJlb+6vaCtbGJ4B5lnOA/NmKDPqlxcMehhY2aMRdVKd
	oEHNTDuMsx26EBZS4z6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdGaY-00000009KkN-3R4y;
	Tue, 15 Dec 2026 00:40:18 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdGaW-00000009Kk3-3Y04;
	Tue, 15 Dec 2026 00:40:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 41D3D45544;
	Tue, 15 Dec 2026 00:40:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261971F00936;
	Tue, 15 Dec 2026 00:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295216;
	bh=KebKLjx8kKbKcahnZNZmUwLfLm+jIDKj+LBOmylEnW0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hu0bbe1Cd+6pGYhHNC3E5m80ereNnKtvh1IQ7BETAmT2nB2b/F7QpYULpyaas2AkV
	 5pdL63xG0fMBka40S20sUIdG/VL2kaW1gtOGCA6RA/ZcMITWCjzTiscM4q9dc8jw5R
	 fXyJWZE7B12GuxjSNlsxBKyQOb1MMIJduyBEXg5rkd+1E04faKl3UUq7ve0wVy4rNI
	 MaIlKpt8jV2UhKAsvmPr7lt0acgic8O2ihZo0fdApBbnW+OlmWhP4oazlyrZGAcjmO
	 UZptYeJZ21JfqXvkqTmbTljxqAaAnE3TxdJdzb0Qp/QgKz3P+zg4VnwDHyd1RfXtna
	 CAufAgi4WVu4Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9C23805DAD;
	Tue, 15 Dec 2026 00:40:16 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: dsa: mt7530: skip multicast entries in
 mt7530_port_fdb_dump()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179729521465.3760603.10530168856115277146.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 00:40:14 +0000
References: <179665763555.1182088.8020433850367911296@gmail.com>
In-Reply-To: <179665763555.1182088.8020433850367911296@gmail.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: chester.a.unal@arinc9.com, daniel@makrotopia.org, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 07 Dec 2026 15:33:55 +0000 you wrote:
> mt7530_port_fdb_dump() walks the whole ARL table and reports every
> entry whose port map contains the port. Since MDB support was added,
> mt7530_port_mdb_add() installs multicast groups as static entries in
> the same ARL table, so these groups are also reported through the
> unicast FDB dump.
> 
> This happens whenever a multicast group is offloaded to a port, e.g.
> with "bridge mdb add dev br0 port swp0 grp 239.1.1.1" or by IGMP/MLD
> snooping: the group address then shows up in "bridge fdb show" as a
> static FDB entry of that port.
> 
> [...]

Here is the summary with links:
  - [net] net: dsa: mt7530: skip multicast entries in mt7530_port_fdb_dump()
    https://git.kernel.org/netdev/net-next/c/2df679bae0f9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




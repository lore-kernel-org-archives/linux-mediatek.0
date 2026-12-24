Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F95A606A31A
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 10:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G49XNBiu;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=jG0tjIqi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gXq4cWnyycgeVq8T6LIKJYjDNRUNhvhvZ88tWSx1Cyc=; b=G49XNBiuuvLvRH
	tNlW3QbpNYxtqUIk+eLeZeW8pVeKoKHgOmnbmgw2SDYlgqyPT66baxD9WPDsqx6WjHvVVCAUXFrn2
	XMggsULDbcCZEv5Me6meatjHJuWcel2iB+DRm6O36+0kyccHQwQhut2NEH3o1VBYtDyk0pzUm7TeN
	gk91xlQIrSphYDLLJoWHLZQO7rY+4Xj4qo4FTxB+qNxcczv6Lw5cZvl+ZsaLyyZSZBFCobZRpl5cm
	m1swFTDQandBEJDzFglLSqr1nfLydkodTGdJcMv9+YX5bMW0IElsEDB/Ee8ZhX3E5zIsCXmP34asH
	ZASr1zGH4stVUyerZiqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfsM-0000000Es8R-3m50;
	Thu, 24 Dec 2026 10:16:46 +0000
Received: from mail-10696.protonmail.ch ([79.135.106.96])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfsI-0000000Es79-2CG8;
	Thu, 24 Dec 2026 10:16:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798107398; x=1798366598;
	bh=gXq4cWnyycgeVq8T6LIKJYjDNRUNhvhvZ88tWSx1Cyc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=jG0tjIqiVOfGcZ/2OMk694oEDrLs1F+MPBWQ5xdXFNv4svEZG83jlAYT2r9BJieJ7
	 6Uw/2X86nzSmKbbJSCVb54tczWNZoMaLPIqTCTB8xw850/fYYC4JnCdRbWvbI31/fq
	 ysEqZoGUcAGC80WhySicKVCbVX/0K1ph7qE0sQ10o5/SIMgY9koWfswtPCNnK7xkRM
	 W4DHPBtIy6Zhl8Gm36Ex2AU0FKbwnbTg6py7HiqNLhIbpRxaGzS9TD/cU+q9N4Qo+g
	 WNiPMm0pc1EWGh+q0zSP7lJ0Wkpfj25wq5cHMv/qNml1lB4eefuONwRBjSG1NZSQUC
	 SkC2/WPePfSTQ==
Date: Thu, 24 Dec 2026 10:16:34 +0000
To: "kuba@kernel.org" <kuba@kernel.org>
From: veltoscore@proton.me
Cc: Felix Fietkau <nbd@nbd.name>, Johannes Berg <johannes@sipsolutions.net>, Kalle Valo <kvalo@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v4 0/2] wifi: mt7601u: add Access Point (AP) mode support
Message-ID: <yJ1exxjwNeMD2Gh6dSJnb1d6xf_64Gei6CJrYJgRBCKwqk8dn2ExMNToTGGNUUHAcqOPUwAIZJ6FnnLlCRGWRsEMCiMhhaFbzedTYL_iwGw=@proton.me>
In-Reply-To: <20261224-mt7601u-ap-mode-v4-0-737ce73381dd@proton.me>
References: <20261224-mt7601u-ap-mode-v4-0-737ce73381dd@proton.me>
Feedback-ID: 240210057:user:proton
X-Pm-Message-ID: c113161dc27929f953cf55f648ca75812a71f90e
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_021643_840127_095028A3 
X-CRM114-Status: UNSURE (   2.39  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apologies, I missed Jakub's Nack on v3 [1] before sending v4.
Dropping this series =E2=80=94 thanks for the explanation and review.

[1] https://lore.kernel.org/r/20261223084939.7beeee79@kernel.org


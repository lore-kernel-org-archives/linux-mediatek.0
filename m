Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756A4606A31F
	for <linux-mediatek@archiver.kernel.org>; Sun,  6 Dec 2026 17:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IT/gP2gA;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=eLwL24y2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a9JHBakU3oCH7/Y+seQAsXzKPEZklkIHCOH4OmB3xvY=; b=IT/gP2gAW7MwxG
	TUYDYdP9kV0Ks7xXJ2UrzGxxXsA6zctNxLU4pjO3VQjjUdDvTwwGHEsCl3g2e/vN2sCiy27YZCgou
	Myu1rAETIEFGQ2PD6ueY3/kOKrSzKrKQHaFMJA2P0nmjK0Z62WkH3tv2Rv5666mU8J4Smuu1c+aDZ
	46WpgGYO+WI/KAcqhAi/ptV4zAMwK0L0E4qIjeqzULKC3mLYVlvZmdpMOyKfPaQt9w3TuD5AIDw8O
	/+XMOJbLEselA8ms/1v2borj92KO5e8yxX/G4h+J8TZVWeEMjd7OJlMNEZu8fqaO8RgQPNhmlyPT0
	PQcKr3DDogZdWnAia5Zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFmr-00000003qNJ-3ugA;
	Sun, 06 Dec 2026 17:12:33 +0000
Received: from out-249.mta0.migadu.com ([2001:41d0:1004:224b::f9] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFmn-00000003qLp-3aad
	for linux-mediatek@lists.infradead.org;
	Sun, 06 Dec 2026 17:12:32 +0000
X-Envelope-To: linux-mediatek@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=a9JHBakU3oCH7/Y+seQAsXzKPEZklkIHCOH4OmB3xvY=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796577146; v=1; x=1797181946;
 b=eLwL24y2a+GeoKbptcG9gWGUW1SjhRsqczMYEqLyAShl17+KG9Qf9ZtAgYmg7ewpkKi83twl
 GgjTNDdBRL+g8HKrJmrSUNZuaJcVkD6U6LYLm5mhTAHEoet558qdgBJmuH2VUqjCSnbtvduyhnl
 vbfU8f6xrla1igy64+ZYseDlUX50oO9/8o1FptUkZcyzM8dZSH8dzhQFNYA+OX5DhRll/20Zadq
 DHnZtGVlcXTGHNaTz4r1c5OQL9X90jEaiiVPKGoKxCPRaOAzBXpKp/IiNvAmYIM63U9RnfU2MV3
 GUAXB5/AnNlxNurWxZZxXcGgBve7pQGgxJpIHPdyE9QTw==
X-Envelope-To: linux-mediatek@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 3634959103f43a75;
	Sun, 06 Dec 2026 17:12:26 +0000
X-Mizu-Trace-ID: 3634959103f43a75
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Zhi-Jun You <hujy652@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Deren Wu <deren.wu@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	JB Tsai <jb.tsai@mediatek.com>,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH wireless 1/2] wifi: mt76: mt7925: let the firmware handle TX block ack
Date: Sun,  6 Dec 2026 10:12:08 -0700
Message-ID: <20261206171208.56613-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHGaMk_Nb5-Yti0vXAHf9q-hVFWiOWfv=KMKg7pd1aT7z1Vp9A@mail.gmail.com>
References: <20261204020518.10166-1-lucid_duck@justthetip.ca> <20261204020518.10166-2-lucid_duck@justthetip.ca> <179639218196.50044.14470548991559937611.b4-review@b4> <20261204235906.40978-1-lucid_duck@justthetip.ca> <CAHGaMk_Nb5-Yti0vXAHf9q-hVFWiOWfv=KMKg7pd1aT7z1Vp9A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_091230_391963_86317051 
X-CRM114-Status: UNSURE (   4.21  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 6 Dec 2026 16:34:38 +0800, Zhi-Jun You wrote:
>> For init there is one candidate. On a Netgear A9000 the capability
>
> Which one are you referring to?
> mt792x_get_offload_capability or mt7925_mcu_get_nic_capability?

mt7925_mcu_get_nic_capability, the reply the firmware sends at start-up.

The other one reads a feature byte from the firmware file, and that
byte is 0x80 in all four versions, so it doesn't tell them apart.

Thanks,
Devin


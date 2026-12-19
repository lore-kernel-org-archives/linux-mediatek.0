Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B2A606A696
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 05:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nazeno92;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCFjM88G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=N2tIbTmIW2v0NMrdAMPDm/6zOU5zkzAO80tX0roKOJI=; b=Nazeno92i3P7Ujrd/fG5vWn7bu
	VloBnqdba/VJcNxiqeMV52AqjgkfXRcWpGlCiPLxYU44yEvEllNhMeCq5Q1eVNC44jRYn6hGEF8tL
	eq35tPnIA4b37f5zY4mKGrkZIDmJOmynkDRDSqGTpkRQvgHfelwv0u9jRkrKlwVmxasZKrxsIYVyc
	iAMVUUUjTE537S9l8fRaQA0/LAxOPIWmVUYgVAWsp//ImrAb3+pWasygu47cYI4uHjkj6XEfUtgQj
	sfEsgnatIc07e/6hK5O2zEX16K8n5aBfOc5F20lGyPPcQr/fT1HnNxAwVzq3Iu6R2H4SNTTt4Bvej
	OK1TMduQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen1H-000000045gz-43Kd;
	Sat, 19 Dec 2026 05:30:12 +0000
Received: from mail-oo2-x0a.google.com ([2607:f8b0:4864:31::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen1E-000000045dq-16LT
	for linux-mediatek@lists.infradead.org;
	Sat, 19 Dec 2026 05:30:10 +0000
Received: by mail-oo2-x0a.google.com with SMTP id 006d021491bc7-6f9b24c99b6so885302eaf.1
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 21:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658204; x=1798263004; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=N2tIbTmIW2v0NMrdAMPDm/6zOU5zkzAO80tX0roKOJI=;
        b=QCFjM88GFDxhhbu468q8XNeZlw5Bbknq16SpQlCmcwH0fuUof/kDQugGT+v3GLOtta
         JHQ18ySbWkbBAJgr5W1LOUWEXCgosulEhlclnshxMzj9TWQJVy8zDfwmhzPjtkPptHEH
         pUehAM6j3FGH6+fBrb7kOSgCZ0/fE/Bsbfg8k05tiFfbSOcZDEcwb2rsQKCLQLTHzgH1
         +EOTZrwSVgWZYaIis6MHA2vGQGy4NtSWsUekENvtxxEzj0zbjDGZHIfdA7wpoC+v/dy3
         q9Yo2xFVhcnJ3pr3SgDelYHsorq5+9o0+z/t5JUlbLiccFCOmGch947S04QhNQ+w7AiZ
         Bfdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658204; x=1798263004;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N2tIbTmIW2v0NMrdAMPDm/6zOU5zkzAO80tX0roKOJI=;
        b=RH6Tt62rlbau0kPUyOjPpNAgtxwShP9M+9wO0CQixjEt2J9lRWWiNTItqnARi1GHta
         mDJ30PZL8AtD1Cyulc6RMB8RpxZ8mZL/NWHUxbFKVk1Aidr3bLpkHIIjyxvyYtXZQ38p
         3K8FadqshEc9H6LJNHOyMuONPZtHCBhvm6e5Rv+LWdth30QrEd0zZXFr9JnKBYe4XjdR
         /+7BZu7DrZNpcO25uk4VwjFUHzGrstRJPUX6aH7rF74gx0dffN6LX2RyTHMg9lT3IiYE
         o1fmUl5pQnHpzbNQ6eXN6KfRmNenlh/rKYxqELDT4zx0Ib+CIvkNpd4AFB21+ousOPEr
         5yUA==
X-Forwarded-Encrypted: i=1; AL+hErFZocGaCGcg/2W4XAzqyxoSifm2xA6rmV7qmdRAVmGl4Twjjl7rkf8DqRFQKjZwvOj5CUNNFlQD9RbRTSxA8w==@lists.infradead.org
X-Gm-Message-State: AB4q+uEHsxrnivm4lOe+/uxly0GXgSw8u5Dc3nTeD9C9QroN8PEssgUl
	s1QNqObFyhJ3ahZl2S/x0ZuWbAM5JS3iHKXbO7yzm82z87IPrk793Pbw
X-Gm-Gg: AZFdTZcHQ0CeilTf+N3NV0toIlb/ZrXw9qj+3yoNQPxJA1Rmv2cQvKlkQG54cIe1cng
	bz5d6h9LYWQqqvD91Q+mrX/nTfNSirJ2V9YxpLeS0561PuMjCRWwJ4ehZSubZM/6jHUE6WsQ45g
	8WW8+n5TT2LBKuR6AUmOhAeAi3CiCjFjxUDkhbGFJ2nHLCUSMyf81nLABU7HBy7AorKi8cqyAaN
	3MAYbYGWZcsQffZm8qNi6wJVC77qba6y8GYyeTeqA2NzwEgIGAQ8nSk1FlUlmQDoKf3/NvIjTbZ
	C17swMsFBK74F2mRzD8TjplltUvU75CQNGB1NeJ7VkYK1LuPIi1JIYeoz0G8ctGZAUsh/FQQuV3
	PbANofl/kzVlhpJLCXsExC7vXty+OB9l+ph4a3CsF+0mdeEkAVI75iiRyduV7BicbbOESN9GOw0
	Q1/fVVUl2p9ac6RBXa9XcBK5TlYJi3qG6SGLRFaAkaYLxEsCDtHfmBRgo15KxkkkQz+vF+EoWrU
	8YZz34kfIxXbgczEvT+Al9hWJkudwjqCUBSdwv4Cw82rI7xsxEBtB7yaV8YsUtLs7yDtUhlyO6s
	Y6jUhretnqlen421EuhKPUVlAawLbN/y1cZFMWugwYw68BpkHi7Mlqjnvfxb0zxgo1I=
X-Received: by 2002:a05:6820:1f04:b0:72b:7013:306f with SMTP id 006d021491bc7-72ec665ede0mr401254eaf.38.1797658203520;
        Fri, 18 Dec 2026 21:30:03 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e5827905fsm817844eaf.0.2026.12.18.21.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:30:02 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Subject: [PATCH 0/4] wifi: mt76: mt7663s: fix system suspend with WoWLAN
Date: Fri, 18 Dec 2026 23:29:56 -0600
Message-Id: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQqDMAwA0KuUfBtYO7GuVxl+VJtpYLYlsWMg3
 n2wd4F3gpIwKQRzgtCHlUuGYGxnYNliXgk5QTDgbm6w1j5QZmmEutE7lYyt6iEUd84r7ocfUBM
 X1KaVcsI5unvyLvpx7KEzUIVe/P1vz+m6fl1/bgt9AAAA
X-Change-ID: 20261119-rbrue-sheldon-upstreaming-mt76-sdio-suspend-ba23d72a7884
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Deren Wu <deren.wu@mediatek.com>, Wang Zhao <wang.zhao@mediatek.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658200; l=1468;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=k3UU+6UUovxQN9kpx/0i/Z/oQ3SJng7yx0VugPU27Yc=;
 b=oQC+jmlkOuxSPxl9BfhmszmOxZW38UG6VlYMoDTRdCZs8NxH2a5qX+gwn+1qfLvlceQPWZr+h
 ddhUMQo54xAD/BcpryvfMu677zwEvBGzErggOam+CicuiSyZdluCagZ
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_213008_338464_9A91E191 
X-CRM114-Status: UNSURE (   7.85  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the MT7663 SDIO Wi-Fi module of the Amazon Fire TV Stick (3rd
generation, MT8695), suspending with WoWLAN either crashes (patch 1) or
hangs on resume (patches 2 and 3). Patch 4 restarts a worker that stays
stopped after the first resume.

Patch 1 touches all SDIO drivers and patch 3 also mt7663u; only mt7663s
was tested.

Tested with 7.4-rc7: four WoWLAN suspends of 1 to 2.5 minutes, three of
them started under traffic, all woke up on a magic packet.

This series was developed with the help of an LLM.

Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Ryan Brue (4):
      wifi: mt76: sdio: initialize the wait queue for all SDIO drivers
      wifi: mt76: mt7663s: park the TX worker across suspend
      wifi: mt76: mt7615: keep the rate and stats works off a suspended chip
      wifi: mt76: mt7663s: re-enable the stat worker on resume

 drivers/net/wireless/mediatek/mt76/mt7615/main.c    |  4 ++++
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c    | 16 ++++++++++++----
 .../net/wireless/mediatek/mt76/mt7615/usb_sdio.c    | 21 +++++++++++++++++----
 drivers/net/wireless/mediatek/mt76/mt7921/init.c    |  2 --
 drivers/net/wireless/mediatek/mt76/sdio.c           |  2 ++
 5 files changed, 35 insertions(+), 10 deletions(-)
---
base-commit: 5b05cc15b1f4ca4dd7f0da47e94cc44f897455a5
change-id: 20261119-rbrue-sheldon-upstreaming-mt76-sdio-suspend-ba23d72a7884

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>



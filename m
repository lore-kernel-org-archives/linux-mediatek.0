Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC7D606A332
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 17:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gf/KhRHd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJGTAetg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=; b=gf/KhRHdxuZ5VO0CGh9HOWQp/i
	ICiFMTtDRu9VMclgLAc3J4FSBQgE87+us+gUVIBtLtBz4+vtlBvcaFl0tMTScb2nW5KCgmPMDDqNo
	nn8n+ceWyPTkN7PIGArohIDsqYcQLbyatzOH2UM1rvaOLf9PcL3lbBfmeUNe47gNCT6ncGPRJo10x
	U1mkUNHTqmXjH3AdKLZto4ryOtQQHr8pxwB9mbB3CBLS3VCeOEtvQPcEZyfRk1FKrmmHFkm+VIA9o
	cP4AM8NHcrp+3RngPmnJu3VNs+b+HUZRjxEo6CIJrb8CPK8D/cVS14DgolA1Y7xarRY4faHF4gjIi
	AHVNw8Dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdswR-0000000EeYJ-0qPc;
	Wed, 16 Dec 2026 17:37:27 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdswO-0000000EeX4-2IjE
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 17:37:25 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1b546061d58so5233447c88.1
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 09:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442643; x=1798047443; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=;
        b=CJGTAetgCkx19RLnSWwxqZ6nDqYwG8/2r+HUzZ1ynJrNESmHufbAY4YlCFH07PnDWH
         /NUSZVv8ZowgX3GLkrNJ9bZWPz/6HIYseNk2VdFA1W/aqvaGNesvfZVm3Y/687IXR7H3
         76BOoCJQL/lVmv1HVAIHiO3BAUDfaeGp3FamwD+0Wg/H9eYtmD6yXdGKJU43Esz8Msie
         BG6AJdn7VzhtggnxvqyCw8iXditxAQuiVVAwZmpHe6y8zNY5M3HGcActrIDZIQUxZq91
         W2De3AhDIAgDxiFmMjhH+KAdicwHZNV34gO5CmbndbtNsrUJW0ixZyljSGk/yqCYbxL+
         mJpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442643; x=1798047443;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=;
        b=u8zSbGQqzoSdu7wI31CUATZtg/Rugd12/Nn7HoqGqJCll0Op7uoVla6UAK2f01rMKt
         /ja4ZFRxRWDuTtYEgK1wAZ4eGggehOE6oUqJaKLbOJUTu6VZhReUKBSX0JRZwAKoPh8G
         VuxCWUu/ycl0DK7fTdoO05TbNx46sZHJ7iWksS7/UPbHdbmHgk+HChygiVcvAKhVAGPu
         7GnXalEZHkQSGG7KRdP+CteOEbK6CT76chSjAhUJZXYrKr73An8xL8tqe9RdmKXIw8KI
         gMMvYRabazVNCH+wwphwYk+zCORzyTsQfuQdwbJYE7GrEsClIMWl1YtUvsXavvOCzqOk
         0MNw==
X-Forwarded-Encrypted: i=1; AL+hErH0nMn8P98l4t3Ot+RQCW98nyyG9HXCZB1Z5A5lbGPgPieDYVey1YPoMaYixxWyGtC4xe7mgEYsuNo90JVVAQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFikwnJ//41BGlWoNgsldmLA/f4VI3df9N8jMwITHpXrYff9ler
	N6F9FxfeH6wr/7pPlkMPUchttM5gHSvQQ7obvUuvGM3D2mjpIxDYJVd9
X-Gm-Gg: AZFdTZc6NHekeiWryf2uOjm/484bjNG5aopK3ndzO+aflVvPQ/Lxo9GkKfiw//5b8qP
	17t8IYlIbtpOfiokPVYKoLnI2tGe7g/UMbbPcQe7hpN+5ofpsgTxGQuYEZTIcsdUkQHT2cWueIk
	F2yckUILZmKIiTSleCT/aH+tKbY8NL3/hzGQZGTIGA4ZNLt2eCD/+h6wBDvhMARQB4EadgWj9c0
	SKzWzGVhw4bTyVhwwYC2qaeY82FY33a1okS5KoB0yoLNEdi8eMZQVdoh3RLUrGdP7MY50ruaKjd
	i/bUcug1nQXdbgmdkrJt9mA7ShVsCbBHszdkRZegGnDXl1aQCVQFTVl9Cin1gQm5hwLCuXy/JSc
	Bn+gcTja3QdY65JtxmX19On72f1hdzZvHVt7rJYdpLha36HQDK7oJOWr/WpuvX9LMgnr61CIQcd
	PWJ7rh1484V4aX3C7P1mF/80zQqKkPBYZu0Ufdidg32W/JC+jtc6mRAzLUyI0+EXArPIHzXtCsP
	2dq/cYHzqWaqQxp878bRn8oOJj7aAuKnUOZ3e2YChR+o9me+oMkWQCXod/KsFnirgVN2rr04Vz+
	TR2VCw93FKHBHkm6AEI8zOtPnnGelv1hfmcj/rg5mMOjkmqd37zzivvJTgMvWTJHAB0zvBhi+nF
	UuAfQGtkRWsS/gGXvpkMpEM1rpDVsbQ==
X-Received: by 2002:a05:7023:d21c:10b0:1b7:71dc:8d7c with SMTP id a92af1059eb24-1b8e7ed6bcbmr3166324c88.1.1797442642914;
        Wed, 16 Dec 2026 09:37:22 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:22 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Subject: [PATCH 0/3] pinctrl: mediatek: mt7981: Fix wm_aice group names
Date: Thu, 17 Dec 2026 02:37:18 +0900
Message-Id: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3dwSc0sLQ93yXN3EzORUXRPzpOS0FAsDy8TkZCWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgBQZix1cgAAAA==
X-Change-ID: 20261217-mt7981-wm-aice-47bcfd809acc
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1053;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=5Ph5XaWLCIm6TYAILaoKBagnyyad6YrnZyYi8y8hoAY=;
 b=/88hVqp3EUEkEuqiVnklsE7VX63+FsZmRYpIw3ZXVw0mDaAtBUMVn8yLIRly3lTEyVHLi5+Fb
 nQsEopaV7bfA9osT5Vja6SakptMDyM2KYm0UG6y1MBiM9Ete+QQDEm4
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_093724_591549_9F902054 
X-CRM114-Status: UNSURE (   8.56  )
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

The wm_aice1 and wm_aice2 pin groups of MT7981 cannot be used. The
binding and the driver's function list both use names that do not exist.
Fix both, and correct a typo in the pin table of the binding.

Patch 2/3 can be applied independently of the binding patches.

Tested with dt_binding_check and a compile test, not on hardware.
Prepared with the help of Claude Code.

Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
Minase Ray (3):
      dt-bindings: pinctrl: mediatek,mt7981: Fix names of wm_aice groups
      pinctrl: mediatek: mt7981: Fix names of wm_aice groups
      dt-bindings: pinctrl: mediatek,mt7981: Fix pins of wa_aice3 group

 .../devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml          | 4 ++--
 drivers/pinctrl/mediatek/pinctrl-mt7981.c                             | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261217-mt7981-wm-aice-47bcfd809acc

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>



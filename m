Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22DB606A336
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sbph8KLG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qsG6TeV4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6n+J3wgCyBBiZ19p67a6lLI7MdirTa8MLTbLzcubNn4=; b=sbph8KLGP9GW2Bp3niCkDN2MEZ
	zNzTB+9li4qXkS9pw3QCNzU2DqfNKexzY1yOFCFit1FyH2C2arCVwL+udhOfQgP6WrQnuxRfjAB1Z
	i/2reM/vCkd1RRvXRpNEMpZSsmJDeuyIMjrbdAoVyC0w0K1IOHKWPVSJHOVDBcc4Nrdo9EjjuoUnK
	DHj2qZG4gTkrPiGAVb23JoXFtCxA2rFCsN4IoQjNHCTRFRksHDXiPB5b6cTRN900vroy6Ff6DBmHn
	9mYRfskMICo6p24DKyzPPN3r38K7u9d6DdBNn8sWbQazMKsYmHSn9RGquzUORe9xBqtE84ryGDCsO
	ekmuk4Sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpkr-0000000H2G5-2QWI;
	Fri, 11 Dec 2026 01:49:01 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpkp-0000000H2Em-0RI0
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:49:00 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1b5d5f9938cso116280c88.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953738; x=1797558538; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6n+J3wgCyBBiZ19p67a6lLI7MdirTa8MLTbLzcubNn4=;
        b=qsG6TeV4gqwqufITgye9GwyHpec+0belYEej1M7rr4VsZ1tPcjKCwvzrZ9hOg5Ll65
         LFuO7IsgAGxNDMuFgaaSlYDC2/4LM7VKW9MA4+qgIK6osYA2cxYVsT8DsK/ZLoKRrtPK
         4rdmoFQNBzHWxh7Uw7zjL1eOyeyTGUshrbwwF9ZUmIDhhHG7CxBCVEf7c9zgXSmBwTXK
         bnxIKO+OgHOnvzviYxdJRtX/SNDTdB74IZ0YHIny1ieCNnBJpj3WWUhhb5hkf6l1aB6v
         FNAWnqGP82h9LLRgmyW7ABkogP1awxyUOtHv/z4C+L5BultfYknisXYJ4UJg5X8hEdMS
         0sKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953738; x=1797558538;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6n+J3wgCyBBiZ19p67a6lLI7MdirTa8MLTbLzcubNn4=;
        b=agADn87mncPUfIqENw43TxYT0RRMqfPlLHvlXXDDcpcw/riBO161DHG6BgMymFhedw
         ZDcj+lMIC/76FUHqpuzlq6FKSYo4EYhFwjO9iGuEDtUmzRc5NY6F9gcPmKB9BptGJnKh
         kGSMjo8Mw0gD+8f/UqOtW1lrLf6530C+F7R/JJqUegLdm5QKeJQYSe3mBVu7Ble91BUZ
         bzbiWHnQxhIDZ730vSy80FpPcPZQcoUzsbLTQ/fpeXjfu00tacDWbk5szQ35lwNxOp6+
         kuTPu505kQ5RBzYJ0gd5aQuPfRUiPgc94FwvgYlRVXyVsk1ZOHZ5u5qdiRDY3Dx2CUFx
         BmKQ==
X-Forwarded-Encrypted: i=1; AL+hErEJOBbK+k+wfcl7K3Ur02a5huHWxEJiMHyMg1X9n3aF5rG6r45gh2FZBazG/+okhOvWMPTyIJteHS7wIyRqNw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+TRr0tHTvbx7d7b/W0N3UurWy/BFs2OQCumhXutz46H7zGcPzG
	bGBr1vU7lQw2RDGabDegcN2LS7nu0/6KOJI4MLo5Xd+8m61d0w/oso5XmKzJq9wL
X-Gm-Gg: AZFdTZdp6MmrelMWBchmI/hdtAOVclawj+iys4XDq5aITjlcjqvFLsdbr7fog0pbUXf
	CouRtocMOo2d/WhfMLcspzZ2Tv+3U/UMHmgTZxS2YIbDccWAElBsQIWXLjt6qbW6bXH1x8kYxxE
	SZTgAM03mr/wMYjhM+VbBOiNVyPn/c3weBd5baX0bnE98ZQkE7Bzbm1X5GobG8Xw4L6kxMFSnLD
	1z9TuGTcYa3VYFfkxvnaOqb1Srq0coqdM6ug0eTYOfrImeRUh6TXIIe6EG6tHugmduLyVuZ75E9
	AZEbLowmys6nZLKHIQZ8euRZ/cLm1PjPDLSsaTNEh7jh0Eo6GkUqvdpnYYr8WtehO11tcqf4Adk
	vEW6/Y0zEp4Hnt6SdeIV0q226vA00g2i8dE83SahqcSiresMXQFxZ+bC7KO2NE6/6Z1DIugGqJN
	GJ5+9XDSqDOxexzgP+Dua4OSl4IU0Z4RLVOr6ih3F3AqxAI9mL+VzEaUvyPgSzIP1v/SDBYlFLH
	szxr3guBxH/kMldJk8TNIYRD8PMoNSe6Hn912QzdmfsS5vnsxIjKpFbEH3nrppJjk7jdgNj2420
	sAAeMb+0EZgoveU6C6rwDyyL+sBCHcyVOfDU
X-Received: by 2002:a05:701a:ccc6:20b0:1b5:9d8b:fc85 with SMTP id a92af1059eb24-1b614e62eeemr988325c88.30.1796953737830;
        Thu, 10 Dec 2026 17:48:57 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c27e80sm393283c88.10.2026.12.10.17.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:48:57 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org
Subject: [PATCH net 0/3] net: airoha: NPU/PPE IRQ, device-link, and stats lifetime fixes
Date: Thu, 10 Dec 2026 17:48:49 -0800
Message-ID: <20261211014852.2956651-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_174859_175249_CC7079C1 
X-CRM114-Status: UNSURE (   7.19  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This 3-patch series fixes three bugs in the Airoha EN7581/AN7583 NPU
and PPE offload path:

1. Mask REG_IRQ_STATUS with NPU_IRQ_RX_MASK(q) in
   airoha_npu_wlan_irq_status_get() so one WLAN RX ring handler does not
   acknowledge the other ring's pending interrupt bit.
2. Switch offload consumer device links in airoha_npu_get() and
   airoha_ppe_get_dev() to DL_FLAG_AUTOREMOVE_CONSUMER so consumer unbind
   or probe failure tears down the managed dependency.
3. Release npu->stats with devm_iounmap() at the start of
   airoha_npu_ppe_deinit() so Ethernet teardown/reprobe does not leave
   orphaned mappings on npu->dev.

Patches verified cleanly against torvalds/linux 07aa4b02b; backports
compile-tested and runtime-tested on Linux 6.18.66 / Airoha AN7581.

Yanghan Ye (3):
  net: airoha: npu: acknowledge only the requested WLAN RX IRQ
  net: airoha: autoremove offload provider device links on consumer
    unbind
  net: airoha: npu: release PPE statistics mapping on deinit

 drivers/net/ethernet/airoha/airoha_npu.c | 9 +++++++--
 drivers/net/ethernet/airoha/airoha_ppe.c | 2 +-
 2 files changed, 8 insertions(+), 3 deletions(-)

-- 
2.43.0



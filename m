Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAAF606A322
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 16:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2b7ttpQo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mGszcgzCbndj8fidYYBDWXa1qQJ/9moDU3bUpgyIgdk=; b=2b7ttpQocUvodC
	5iz41k2GI7o2zM455TZjeyt70ayUDKtsxekoHGfPelBpAt6szBVI7JZqIsrw1T+xtXIzfP8/4Vq8M
	V1LhNkO8HSKY8FZWpmHUNC45sjjNxn541Ivga0UYzjGWBk+WgAaQ3Tsbq4k80XKjaP8NRXx4gg22S
	bAxK2LCr+Vdn2Fz7UXc93wQLZjk4FyZmEPxywXRzkBI75WbZRvwVCfXzqEvyabgvPUOh3rouXuBIo
	Juz8lFSs6BBMvY5I3mbfXFzcFVfHuyhLBC9FKMnQZm0erq3X4cB9fhA2OzY+ha2ncd7FKZVfktvxX
	CUnNS4COJSc1z/NN4shQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnAz-0000000C9Kb-3nDC;
	Wed, 02 Dec 2026 16:27:25 +0000
Received: from mail-e842.seohost-mail.eu ([213.239.133.37])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnAw-0000000C9Jt-3yFn
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 16:27:24 +0000
Received: from static-46-238-236-132.awacom.net ([46.238.236.132] helo=localhost)
	by h84.seohost.pl with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <piotr@kubik.pl>)
	id 1xYnAt-0000000GEzA-18YU;
	Wed, 02 Dec 2026 17:27:19 +0100
From: Piotr Kubik <piotr@kubik.pl>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	StanleyYP Wang <StanleyYP.Wang@mediatek.com>,
	Peter Chiu <chui-hao.chiu@mediatek.com>,
	MeiChia Chiu <MeiChia.Chiu@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH wireless] wifi: mt76: mt7996: send no MLD group in a non-MLD link operation
Date: Wed,  2 Dec 2026 17:26:34 +0100
Message-ID: <20261202162634.1598058-1-piotr@kubik.pl>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261020103126.46675-1-piotr@kubik.pl>
References: <20261020103126.46675-1-piotr@kubik.pl>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: piotr@kubik.pl
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_082723_149964_214CDF32 
X-CRM114-Status: UNSURE (   2.32  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please drop this patch. Commit fecc93e7 ("wifi: mt76: mt7996: send MLD
link operations for an AP MLD only") in mt76 fixes the same fault at the
call sites.

Piotr


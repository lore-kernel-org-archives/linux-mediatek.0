Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4383A606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 18:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ICCZbnoe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kREzKE2A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OCv5Xph4DR/wGamwzGJb9hW45QJCFodBh4vhmdmM6Xc=; b=ICCZbnoeDpKfrf
	bkv/T69GHCnvZ6+bNsrhV/xLvnz8buR1r2RtTpgIzjLBXUfRL9SnyRDfihrk5yp24FeegFqOXyHhV
	yLE/J4RxURYQjYVyPWgUcpBJtz4e39GIEN/pIvshL5sleenbJi0yhPlJ3E5fyTc1UY7sDmGQkVbiC
	LixpUzXrhWQ9COlbJBOQ3MPkItNF5MvedsPMWj2oCoS4xmuRbSSbTKEe/9k+MQDAFel0B9xfzrQZh
	bzwMhe45/qAxl/4AAlI+Xc1FsYsXlUR2Y0V9JhZkoPvvJWSBCgco7BKErMnTsncD4ABpsyfzNl+I7
	g8m9IninTOVNiKNGYjzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadG3-00000006r1c-4BlF;
	Mon, 07 Dec 2026 18:16:16 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadG1-00000006r1F-24Gg
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 18:16:14 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-387486ad5abso6370569eec.0
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 10:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667372; x=1797272172; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OCv5Xph4DR/wGamwzGJb9hW45QJCFodBh4vhmdmM6Xc=;
        b=kREzKE2AM5uqunryv4fsO8VA43NVcYhhy1/UlY8sanyWPOoJjnvh6py7jRWn29c94r
         0te9TCg/nsRKkaKSO4FkXf4OJFuj9Hslys9H1Whv5w6BX4FF8mZL0vdFAlSOeD0eEi2i
         UN4vcjwDbC+7nmzcAPBvkTLb0pm4oMP5ljhNSIvQg9o9bZKuJf5Xj3+aG4beD0SQJkXa
         z4SWbzf6dX490cI7Loy4QwOkCf+crXpnkDJ1RvGOtWB0eG5YSidF5G6YywrvaXawrZKG
         RwADfxub/hBAVT/LVjnD0yxRpJj4Zce4uNrAxkeCkwQJ5agw9xmnnMwWqDWjrXM2DiLn
         +1fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667372; x=1797272172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OCv5Xph4DR/wGamwzGJb9hW45QJCFodBh4vhmdmM6Xc=;
        b=plF4RilYOfqPqH9CUzcCzOpM1dyEXYfwOdysQLZEqKBP9tye+QSpi6Q2DBbQBtfuEn
         fmNU7eELLSmg+UyJBgiG+++AkPGONmETuhBxrv3hgqmimNoAR9fIsNpdR31bcdbMZTtI
         xtYZlsnYRN5jH/JpvXnEWe07LGf4+se/lOhZdyW295I2XLquYAUtOCjfuMaiyfH3/U6N
         EdEL3EWm1leENFF9BMNRbUTNHzk5PchD74D8RWaq4VKhWzmUORoVCNXB6a/+9jMJpDWr
         SjQq3CKbTgXr9c11kPu4yySuCyONAonV7fs8He7kC1gd+GWVmjsMypnM2HXgfSk3zuUe
         +PCg==
X-Forwarded-Encrypted: i=1; AL+hErH5f9yRx032mJQXFVlc6jDKnT5UbY+PxFosntU6vi3jdwVXCcVz7daOWy9NK+njiUulyg7AzzxfdMzXWmKSdA==@lists.infradead.org
X-Gm-Message-State: AB4q+uF+fqZ1TojUtQ/IIfxhBd7kA0Mz7d8ZKgM4cMKymWyj4xXwVwtc
	7O2F+v9dF0J1gqn2pcm62He2Vv1EObZBfzPxCUwK21pbB3ZHltxfxaCb
X-Gm-Gg: AZFdTZcn+vhbXpTQe37LQqGKHbIekYKiAP0dmtTsxwvMjGv5hAMJptMT3uykm0gyL0C
	KXT5dgynAzoBJqzmIXxRDanRkXx84SEW/k8xFDIsEvZQpgoRbPPxOrIhm6rt9xNu4viHxD8TwlP
	ArU/jSeCzC36TMHpu/yok2Erxi4ss1eT7i1Y1g5ltCJqSAHmE0Igw3NontgWLs3uKmoTP4DvKWF
	bQnA8/IQy6JwPSCSc/H/YX4lYBraejEqI1BiuTz9gciGRUCkolz3uLTsGnTHs8W4AczGCtm6xXB
	2pgcde8glVvRKkjGWZxM6TITlJdshfv0emqJz1V8qaDGQHJ2MV/fc9YVZ3GmtMB6C80TNNvfSSk
	jw0XXmVWm2R1cnEWfez9k+4OdSY0UinLX40GtXmNB2DuLUPlWVOeG0kcvuunTHViUGq/0NfTEn9
	INBL/22bw6JN2f/1MT6tzHuapndZD2TbJYVyFLF6sx0KqMAw0NXsAptCQowq2LyFrMs3iuPONpT
	2wXavo3jN3SkKNIgdpI64NKfJCQk6uOtt+nGCQFD2pa3ILT0bofO68B2y+Nai2lOseyUIjWIWeR
	KKn+AO7UOY2gS/dTZETvc17VVhKs2VQ6naN63z+W44axqwZAokg+IWKA4uoo6XibVWw=
X-Received: by 2002:a05:7301:fe94:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-387521ec3b9mr11497501eec.32.1796667372011;
        Mon, 07 Dec 2026 10:16:12 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm51612174eec.21.2026.12.07.10.16.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:16:11 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-bluetooth@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] Bluetooth: btusb: Use a PM reference during QCA memory dumps
Date: Mon,  7 Dec 2026 10:16:02 -0800
Message-Id: <20261207181602.3668550-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204185017.1687516-1-praneethb2002@gmail.com>
References: <20261204185017.1687516-1-praneethb2002@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_101613_550485_C28FB83C 
X-CRM114-Status: UNSURE (   5.49  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please drop this series, both patches. It relies on the kernel-doc of
usb_enable_autosuspend() and usb_disable_autosuspend(), which asks for
the udev device lock. But both only call pm_runtime_allow() and
pm_runtime_forbid(), which do their own locking. Hans de Goede pointed
this out on the related CSR RFC:

https://lore.kernel.org/all/3a36f24f-c7a4-4b9e-b35d-7f046ddf4717@kernel.org/


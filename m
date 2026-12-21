Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21BF3606A332
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 09:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EkQHvCbQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j0B3Yz4V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v7oMAoSr9zZjiqpcnY56+9M2V/xAHdOb7pbl6Aj0l6M=; b=EkQHvCbQsuCeWw
	+ijoKX9qAtW0Zm5yb466P1dnm5rLnVEs3gsOedBAF/PejX5r3jHzDblkt9TsRLKfO9IldjyYiTUy3
	NdUDvk/xCe5u0Gy4AvcGSlsvszqKgqQo9iz0wPlLzD6BA6Qo1z2nvTdx6l9MtfOR77Q8acJIO6+9+
	f44fXAtEs5e1uFCJvtpWExfgBQKCel1/IgB3edVbJVVGs3ErUkZDN4NWWoT35FLtMWgtF3gMtr7mI
	bvLuJyXIW1d7GeInW7UwUuvitvM86PUTFOu+6TnFnIN+Xsx65ozTfMxCleU4Et/GSh7UVl9C/KGc4
	n1RUJmMT2KViNeuLPe9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZtb-00000007eQ8-3HkS;
	Mon, 21 Dec 2026 09:41:31 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZtV-00000007eOV-3yR0
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 09:41:31 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1b546061d58so10187628c88.1
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 01:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846085; x=1798450885; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v7oMAoSr9zZjiqpcnY56+9M2V/xAHdOb7pbl6Aj0l6M=;
        b=j0B3Yz4VY3W6Bmuc6ufyTJ0g0ma2YXaUuTREI96Oke859f9tfxjLtF61Rjt5r5CXcK
         nSsSdc3bMy4pMK3NTROP1qSm0DZfkpg6ZQH+nnnFItqSLBxpTbc3uFiEz66ddhml4EBL
         79t0WzmjdYuBdKzhSseYkqTGlxa99UzohKJa74pmxvldalho0QtYgjfI6nZ/+WZmTqQM
         hbUbrumCu0FtLPgJ3sl+jS22tum2b5afFLtOpIYFPpvvFGTSslcNRNRAdnA3e3eF70cj
         A+XwdLs0p3NPoeEzr6ReHKwUjcyTKsmb0/scEJm7g1foAvBTWHGJ+hAwXOUp63aUh3CS
         hAng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846085; x=1798450885;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v7oMAoSr9zZjiqpcnY56+9M2V/xAHdOb7pbl6Aj0l6M=;
        b=vsX37U5iU1gTMPT+5PDM21BMjaMc4OP4JGzPHlDfC0xIMNUdObVDocrnonncNH4g2s
         9FvenmOQ9yRiJzRxRKKq+ULa1kxS/Gquojjl9aQ07xixF1fvONynTxYiGfhaC27/0sSF
         q2CRwnarYP+4cWbXl6EPQBhR6NppP4oK5ibiGs1MujWf+MpsBqltM3OcIWW5sYYiHK6n
         EdQfoN3+ur16PJ902/hMdtb1xzItGaoglgkZUOwoTsAbvZfk26hPyAaMyK8P4LtBpr4W
         JXLpTrhqEiCj1fbNAF7qac97j3uCBl9klPrA2zxhMgnyAKDBrNTxARxUcl1nEbwnAAwH
         eWeQ==
X-Forwarded-Encrypted: i=1; AL+hErEJ7RcKGeG4N4yO3Udx0yHdhin6elcmLQavF/WrXVHS6d0y5R1SwCVjZfQrAgnaE20m75kxZcy5kaOL5QTlXA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEaylMXK58qONpExPbhFJQVl/oVdVb2NHmoUT5vzxd75zOa1Vpx
	ZhEurRhfKCZwcEvZloCwNEn6v2l/KV57jpm2M3XDs7JS5aqhX4NI2s5e
X-Gm-Gg: AZFdTZfyLi2Iim0Ap/wAdr4tlXKvR27pg0PVf7Sn2T3zEBOKwySQVFC7if0EJn68lRY
	3PyCFBNSd9Yue/PMQVBOg1cyHUP9P7VqJONyvDnQDeEtK36aemg9aGqj6b1y4q6YPjIVhXr4dp3
	8m+QmEku2J3SSy74DdkVJHJxQY149egYvGVQzONcLEFCyu8anfxR4aEY+w41L1usPrW2HR7BHUv
	BLV2q8QetZRhVTZjxvYZ0mphJ19klUXg47/5r1PDsI31nPFERIamPXJqS0+nkhys07f0K13Q84i
	/SAKpN6Xdk7jKQffmT2WFeJu5aUUHxW9TLCHM+pYFzNLSiDmjhM8R/qPVUReh4KyDprYcRS0gTL
	XXULc58HwtkvcvD0qYkTHbXE+QBM7F2jDIot2fJS4SD/g9lO/mQfLEghbiyFeQ9CINZVIhXiiFZ
	1vlguxRKebhUS70reOYOHvlGud6EXaEPX1uC22umuQxCudNU2CkQxf9eO0NPWW6ZXobGVEXGscY
	07+G2SS5CyE8CuCsmOSqKI89olhufW8BRRVFucYc8axjvB0I8qBlh1/crVJXrD0hsBRSTW1TDVS
	ur7sv38HyfAZwXiqPalptypzg8KrSJAjfmrozGqG3eAkw223krns1aJt5Qg89xWJIkUHOsJciwV
	m
X-Received: by 2002:a05:701a:cc85:20b0:1c6:3104:b9df with SMTP id a92af1059eb24-1c63104bcd1mr1791365c88.27.1797846084936;
        Mon, 21 Dec 2026 01:41:24 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm25486154c88.8.2026.12.21.01.41.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:41:24 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Hans Zhang <18255117159@163.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH 2/2] PCI: mediatek-gen3: Clarify DT max-link-speed handling
Date: Mon, 21 Dec 2026 01:41:18 -0800
Message-ID: <20261221094118.1843133-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218182801.2254782-1-rathodpriyank@google.com>
References: <20261218031834.2719139-1-yyh94306@gmail.com> <20261218031834.2719139-3-yyh94306@gmail.com> <20261218182801.2254782-1-rathodpriyank@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_014129_315029_EC23E878 
X-CRM114-Status: UNSURE (   5.41  )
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

> - If a DT sets max-link-speed to an invalid value or higher than
>   `max_speed` (excluding -EINVAL when absent), it's currently ignored
>   silently — a dev_warn() there would help catch broken DTs.

Will gate on of_property_present() and warn separately on
invalid/overspeed DT values and on mtk_pcie_get_controller_max_link_speed()
failure.

> - When `dt_speed == max_speed`, setting `pcie->max_link_speed = dt_speed`
>   reprograms PCIE_SETTING_REG and LNKCTL2 even though hardware defaults
>   already match; leaving `pcie->max_link_speed` at 0 when `dt_speed >=
>   max_speed` matches the "0 for hardware defaults" doc comment from
>   patch 1/2.

Keeping `dt_speed <= max_speed`: PCIE_BASE_CFG_SPEED only reports
capability, and with optional mac_reset, EN7581's SKIP_PCIE_RSTB path,
and sticky TLS across resume (PCIe r6.0 sec 7.5.3.19), register contents
aren't guaranteed to match max_speed. Will update the @max_link_speed doc
to "or 0 to leave controller speed settings unchanged" and only log
dev_info() when `dt_speed < max_speed`.


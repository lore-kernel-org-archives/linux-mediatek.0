Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E65D2606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 09:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E83NOvi5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i3wtuF/d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CqygBk87JoFaE7xaqa29O5ZqmNx7M+jl41q8kWzeGFk=; b=E83NOvi5+lyARo
	nA3RdBMAZtNgy5k1Lonbmzu0eff9fU+Bhkvcx5CVa2XmybAwZycS2nlyULDvml1JnD7nY3aGzg/79
	6tD5JazuQ0kWx0a8jlFa7+ox/hokCJKLHwBMBAF0Va7bh0yiUVi7jIfDWnTM6Yas4ZHvLmQbw2rDv
	6Jo704BGOf1djbJD14FPSHZwaTRMH08558utd3D5StytyMha+++z4STCU2SHefW35WGuQyj5EGJNl
	7F1I4uzJrogsE6bJA77U6EFrMltLTWV0TTNjgWS1vWtJZD6q3geLSH+EpLmZyCCrdIMet7tg6CPmx
	CMC/MPLcdYII/Bs+vbRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZtR-00000007eLq-0IWv;
	Mon, 21 Dec 2026 09:41:21 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZtO-00000007eL6-3HUI
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 09:41:20 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38ab5b0184aso2562072eec.0
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 01:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846078; x=1798450878; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CqygBk87JoFaE7xaqa29O5ZqmNx7M+jl41q8kWzeGFk=;
        b=i3wtuF/dT2W/hwRHz3ZtKe4WVrHTM2o7BCOdS4ypMF9g3LBEBpaMJsDzVZwb0SRE3h
         jVuoWWNEOs4dUnzHyI2BvVhFynuM/wofYpTtfIAc3tbdyyYWBzUWJsbVT8wTqSB2UmKh
         y9XIrQVrrfnojn7PSDcu5cF0VuBMzRH68OYe4ie4btxllWbloa9PmLTFxzX/MjZ5tDys
         EcU93Q/p0pArUBbaVe4BXBpiyIxH9JcKKEH7ehcwFoZNs2CdxlUUpqOtMsCDzWimbzu3
         uOyKBZMZdZnL8F/uZm4g/kZXfV2z30vZQuN4hG96xR7cM5rkv1SBjCt2vcCErSEPmDti
         U5WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846078; x=1798450878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CqygBk87JoFaE7xaqa29O5ZqmNx7M+jl41q8kWzeGFk=;
        b=Y5DVU3bGWeRSp1F5OUXCFpIgdP/FDB2nGy70W2nwibEIbRl4mm6n8ncaovA9euxh1n
         RoK3pGMniB7twfb6/NJyGuoVZJ3tzx0hS/FfqVj78Tfr9ge5rAf518ZWUox31BHJBDeU
         bIQuh/U76IAxZio4Uk1EcJq11LEWXjZKYsJljA8p2mgFIA4gpvT6WKfumZLRBJo14qBl
         fQE3lxKH0AqG6tjsMnZjOI6T25GneFG6b9wXN21RkSLwfgCS6s3a3y9ze6SXRpQt6ARL
         sScgCh1qsyhGj9kzexhLihDNY4rtJ8nxADtqE9iLn+dFAJ8WWH/+F1+JZAEWDV51HX3e
         9uqg==
X-Forwarded-Encrypted: i=1; AL+hErHijqImShzxLmkswWFtZcX6BPPHt/B1xN1yOvVOBJffrgUJVUYmlhzg0b1NODPrt58rPI7vbQQYFJtxdFAAQA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEuwUPu08JVAYZf+9BBUkb+3p30FCZa7kWDx08N5w3JtcJm9qsS
	EbKA+YjB98rpkgYudDksN61Apw3gZQjC3BGvSqC6mXbdEIUJHyMWfURg
X-Gm-Gg: AZFdTZfq2xk6d69VmqGMoaczzTLP20/o37nGFpRQ4OyzKvn3xRr6P3PrqpAOh0nh8nz
	CZno5ByClq8rkL9J5nFI0XU0wFGLGeACD9xxL5UuqXbUHqoX+huHGgheBtCjqg35Bfu+kzRjcvm
	R8GkoWAAsVTbVDB5hPBr+6ahvj2mGPrcK2LB0hgnuRv8hHZGa+MD/NkzPfTBFFgZ6cSyfkJDzNL
	M1oa4Vtw0TEDkVoL9Rd/45NhLqXBDDpqdJenYP3owvf2BIfAbDlFO08Vf6UCL++rWLlLwj9ib8u
	livth9v/Zeil0YQLr5Uev0JGUYv/XKYMmG3SM2XObTQgMjmolaebSU9L5xilhNQOras5qXBv85f
	PzoaWWkUEaLKRCu16bh0BAfy1LmGHPrEJKkVFPqfzW6C4jk9oyqbBGZn9rvQTExS7qADp6qOxdT
	zliMNtflYKP3q6kq11KwfExgqqFiUc12yM6tdIJwX6HSzbhBIMfQYsCKeNJuxRYDcQimjpX30Mz
	266Pnhgqx6Acv9wcxvRSaeZNFeafv9+CHF/ICwfifIrS1vPMsAk2E78uP8Zlx6DKTnpDozpy+3b
	GeTH+vMNAaMSnPk9BZO8W2J/8jP3S96fBI7G1mu714q/frU+XkBejlY=
X-Received: by 2002:a05:7301:2f9b:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-38a9a04596dmr9361537eec.15.1797846077621;
        Mon, 21 Dec 2026 01:41:17 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm22809319eec.28.2026.12.21.01.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:41:17 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Bjorn Helgaas <helgaas@kernel.org>,
	Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Hans Zhang <18255117159@163.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH 1/2] PCI: mediatek-gen3: Use controller max link speed for link training delay
Date: Mon, 21 Dec 2026 01:41:10 -0800
Message-ID: <20261221094110.1842877-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218182759.2254562-1-rathodpriyank@google.com>
References: <20261218031834.2719139-1-yyh94306@gmail.com> <20261218031834.2719139-2-yyh94306@gmail.com> <20261218182759.2254562-1-rathodpriyank@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_014118_819933_BEA0F39F 
X-CRM114-Status: UNSURE (   5.97  )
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

> - mtk_pcie_get_controller_max_link_speed() returns -EINVAL if
>   PCIE_BASE_CFG_SPEED reads 0. Passing that straight into
>   pci_host_common_link_train_delay() will evaluate -EINVAL > 2 as
>   false and silently skip the delay. Handling < 0 explicitly (or
>   failing/warning) would make that clear.
>
> - On <= 5.0 GT/s controllers without SKIP_PCIE_RSTB,
>   mtk_pcie_devices_power_up() runs msleep(PCIE_T_PVPERL_MS) *before*
>   deasserting PCIE_PE_RSTB, and pci_host_common_link_train_delay(<= 2)
>   sleeps 0 ms. If the link comes up quickly in readl_poll_timeout(),
>   enumeration can start less than 100 ms after PERST# deassertion
>   (PCIe r6.0 sec 6.6.1).

Handling both `< 0` and `<= 2` without `SKIP_PCIE_RSTB` leaves almost
every path sleeping 100 ms after link-up anyway (except a SKIP_PCIE_RSTB
port capped to <= 5.0 GT/s).

How about replacing pci_host_common_link_train_delay() with an
unconditional msleep(PCIE_RESET_CONFIG_WAIT_MS) after
readl_poll_timeout()? That covers both PCIe r6.0 sec 6.6.1 clauses and
unknown capability directly.


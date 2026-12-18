Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28193606A31D
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 03:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tFg1By9w;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qYrvH5+s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=326OtX6Ayua0/PqAnixbwGcS0Ie+fWbfsi7zcf7Xz9U=; b=tFg1By9wtTuBYS
	btfUNowIt4o6sEVGkzed9uyVjKo0TXShU1FlWai1H9M4k0RqTNHkLTalZpTrEyTP312ajKoPdBwzo
	zMIkY7+7Nt19V6CAdve/pRsMmFAPnqq0amMiMNQ9cp831EZOgFBkeTSGjhZ62irhM/G9EbNf3kNYE
	//wpU2iLu0OprZ1aQoxm85KjtcpwUG0YHTruzK2y4kh4+Zir7JnD3o3OPelqGZ6uGpOUn3j7hf9Hx
	4NBRilx82mW6hYmQKIOJ8ZqsS2XfBEdtxB+IXasjtIsmZt+3naHGSUmrw62olqmgfSyf+WaPZGsbf
	xCO2wrBfIaIjIUtg4bog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeOUP-000000016cm-2gSy;
	Fri, 18 Dec 2026 03:18:37 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeOUN-000000016cO-1IYI
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 03:18:36 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-386bd881d39so2953704eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 19:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797563914; x=1798168714; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=326OtX6Ayua0/PqAnixbwGcS0Ie+fWbfsi7zcf7Xz9U=;
        b=qYrvH5+s6MBbv9mR5faqqW8rKOMO7N+Erbm3CrTotXQop+yrrKwGD7FibfgBtcsPkf
         bBzkorShho+tg7dGur2NzRgFXvDSQ00zld/EdvKw3zLKHvOZ/vbu551zANom0eXZq+QO
         0Ww+kN/PlJkMKFV1hiwyWXQtQpc8wfPXZPqFN1Ynd9FSvcHUsFd0TMZztJ1l6ZaA5DCT
         oU9dyg8gtG8+zRPjJ0v1+vavhDNaNw5q0ptcqv7KDp8il2SbNdHZDDSjFW0RDPOwiJhh
         ejVCEnFdf4OhLiaOG95Wtqcv7g+/Otp6ee9hWb4tWAof/UjFmVNpM8IxoRwP0a+Bp+w2
         pDew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563914; x=1798168714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=326OtX6Ayua0/PqAnixbwGcS0Ie+fWbfsi7zcf7Xz9U=;
        b=leK5aGEkXttguv7Ec1rsPtRLG5I9lr4Gj4XWrn2YmO/N0nI5fM1P3Gojkn7tIoGJ06
         SXxupi1vPZmjjskQoobW7Jeyh/VYdFQi6DY7BRZpsz98HBCxHqZIiYnTx0GrxLWcQKEc
         QQnCV50m935/Ai7VztGCwsS2k0NH1UwqdhNhv7Fpykxh0P9bQlPq31DPahL5XwsJW1Ly
         8RpL8euB9iK+MZhiIcNXgwVQZB5JoyzCI14/p0ISdv2zPcH/2iZDVPBc86/NcRAB/vQ+
         Y2PRvQU8Ug5k26TyyW5YU77HGioVawhq1BD7xV71aqcyzbxjYINvnS1zRHuNFln+Ha1e
         8oqA==
X-Forwarded-Encrypted: i=1; AL+hErGDj7A2kO2IQ+FtUBsLTamDjLEjC5yYFL6p8cZ9ACA2q+UGXP6z5ljEUIBav2hqIAwvhhh8V23ri96YI/ezww==@lists.infradead.org
X-Gm-Message-State: AB4q+uH/cL8aYYhMqbIhG/xrzgyenit7L8sHCNCt3W605SCz9eWZi+Wr
	4YB90GUqpZ6JdWHPYlukfXQ1a3Rftsgl4FvIbsxOLe3vBWhGRjDhLop/
X-Gm-Gg: AZFdTZfcbd7nLWZ5eqL8bp9YF6nk14aZJ/4tOW9GtMav/AaY3OEuTz8PgAAx9Mlw+qR
	5gAjzCckZGHrti9LZWywUONHkA0bBqfCt1G7MxC4nNr/BE0Y4XPnkDuN3/n89eXwyW0yUGXV/r/
	MhJDS+AH++lulPS9Oq5r4VqkpyC42Zjow17YsYVYkqaAH4vN7D9QyxICB0Q8IAvNE+9HP1tqPnw
	tOiP5Q+fZj0yRy4+Q9EC/2QBUm83T7DLurvlQIMEB0CFVaMz9XxYv6b5Y6hHzN3lgVk1dJMK+hu
	g/Jf/qyqixDVqX67P6ksAcYPBm//C02d17l0Y2eHIYRyLaPHev/TWqMHcJEfvz3iI2ChkNUUcCy
	r5d5Ci+xZfigimOE4R3lJs76aRGyMs8lQbBu7jcEm1lxTCBmL9KZf0kupTZYQVo5NAses6S403B
	OUMKy7AxexOI5bMwS+DFIfP8UMfFSGkCY7qwp8H76uQ8E/xsKeJ5rHc4LKGtKKEDy1BFptka3kN
	e3MvDnKpPGb4qfWr5HOOTAnkXFHIO+k+ccI0w/Y/IP6fH0/FNY3b90OocsO860xDKD46xHo1/Mk
	16wzl+rGBbIUzySRsRtxDcDKDW3PRGyIYnM+874X6SDwjTisgyY/t29EqkyVAGAC6nVGhfYqzfV
	M
X-Received: by 2002:a05:7300:510:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-38a725e319fmr5611229eec.17.1797563913995;
        Thu, 17 Dec 2026 19:18:33 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm27510098eec.13.2026.12.17.19.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:18:33 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yanghan Ye <yyh94306@gmail.com>
Subject: Re: [PATCH] PCI: mediatek-gen3: Fix inverted max-link-speed comparison
Date: Thu, 17 Dec 2026 19:18:28 -0800
Message-ID: <20261218031828.2719129-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217224103.GA2783223@bhelgaas>
References: <20261217224103.GA2783223@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_191835_358241_54A35E5C 
X-CRM114-Status: UNSURE (   3.77  )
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

Thanks. I'll send a follow-up series to address these issues.


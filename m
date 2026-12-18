Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A26D606A690
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 18:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c2/yNL8V;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cp2tDCEu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/Hi9bvsV98XBM81S45Q0Pmzj7H3c3Midv+717dBlcPk=; b=c2/yNL8VORpWxPb6WY07LozvBD
	m1uzIqKwVImzFO/A833nBc2Khjoaru8k5B1cY51zS9e/paqNW+TwsHQOhbYmP+UQJAZqPbR0eP0FG
	r1dOu6H9yCKVPlac3DVYNBRfw5ACCkvU47ZRNlxej+mxkPzeo4HI9i82Xl2n/0RhXyzw9BYLZu32y
	bfBfq5l3fWlqAheRoTs7CJULQoNxGewPvpbn6V/IQX3aZnu4OOHAVj31BVmQ6xxYRLCjQD8jMF9pA
	gGUJ04uH162WR0QrBln09XlJhsy0c4D1o9eEkT89YRGrJvNSIIP1mpp6/K9w9E6hrODkgwfwvGWNe
	XBBgUIIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecgZ-00000003NoL-1YH2;
	Fri, 18 Dec 2026 18:28:08 +0000
Received: from mail-pj1-x1048.google.com ([2607:f8b0:4864:20::1048])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecgV-00000003Nlo-3Evz
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 18:28:04 +0000
Received: by mail-pj1-x1048.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so1964343a91.0
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 10:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618482; x=1798223282; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/Hi9bvsV98XBM81S45Q0Pmzj7H3c3Midv+717dBlcPk=;
        b=Cp2tDCEuxuxyOF6pX4pYFudjyQ0XjIFX5lEokccQfCnATP57JbGrOViwX/q+T1Vh3M
         om8nHOosI5Jz3G/43g8sNHydbehscHh4owZPZWo5aNg9FxAXFqAESDVxIsM7TfQWPlQC
         /m+9MVvd3NPNhaPAlt2e9Yvt8SYHk+Y62erLTtNeFMhJXp0wOvVgjXrLK6OE4DnaDbak
         0OmJvzHD0WcPeeSe20NHRLr4g1yWYr5+2p0UudpKafzgQ5uW33SE6qNYwNVg9Iwi3FCh
         IIiwG8hrWzpYXxitbvVbST3r24426TLfEJ5z5G4FU/Ii5N4bNDb9aWVi6qheH0u++SBy
         iclw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618482; x=1798223282;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Hi9bvsV98XBM81S45Q0Pmzj7H3c3Midv+717dBlcPk=;
        b=v6H210j4h+UfkC6jIBmn+V8snBRTeTzfM+qve5vG2ssEtQzOt6tV+O1iPuyxZwPSD8
         awGJuAjj5ErWDp2xd52rMPIwPxiatwEeLZv7lq4+SoOSj6SZQDvXkodfMLHG5n1y/MSF
         MBhzl5WMVsqdCj9Q0I6D9vlDP/AveSI3U3attrzV6gr3jFn2BYv6dD8Ly+5myptiRtuZ
         yYhbukkKNZjSGEe4tAnU01/DDkGAZkaiOFgnj2o8f5JSgalb9lF8SbyTCJbTIDmhtof0
         iyLgQcTKdRHlEcL+eAz7joxOqFuWAUy+XaYGEpkQbfwnqoDuJp88Ya4aY3KCL3vO3h/r
         HT1w==
X-Forwarded-Encrypted: i=1; AL+hErFKhlkGwVr+FS8i5GP1pVIFyDxFhHcb7xW6jzCf+IjygQ1RHdQ4Zs1x3ESbC1olYOHnR5ny9crVkB15pYr7KQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uH4QBy6qMH2+7XjqdcFJVdWoC0JQgrr/L49DkCyZi7eVEyENZ6i
	CUn/oJ5c9y7Kh8TXwg/cuWDS5goEAIQnnQIuDpYH0t7vNKJ0i1BI6r7MpOHEo+NUAcBZH+JrU8b
	JVjha3sUXkQYuEnjnXagJ3feck6H+mbHoBQ==
X-Received: from pjgw19.prod.google.com ([2002:a17:90a:4613:b0:3b5:ce85:7e6c])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:580f:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3b97029eba8mr4202507a91.42.1797618482089;
 Fri, 18 Dec 2026 10:28:02 -0800 (PST)
Date: Fri, 18 Dec 2026 18:28:01 +0000
In-Reply-To: <20261218031834.2719139-3-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218031834.2719139-1-yyh94306@gmail.com> <20261218031834.2719139-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182801.2254782-1-rathodpriyank@google.com>
Subject: Re: [PATCH 2/2] PCI: mediatek-gen3: Clarify DT max-link-speed handling
From: Priyank Rathod <rathodpriyank@google.com>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, linux-pci@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, Hans Zhang <18255117159@163.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_102803_821812_F66F2592 
X-CRM114-Status: UNSURE (   3.12  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey Yanghan,

Two minor points on patch 2/2:

- If a DT sets max-link-speed to an invalid value or higher than
  `max_speed` (excluding -EINVAL when absent), it's currently ignored
  silently =E2=80=94 a dev_warn() there would help catch broken DTs.
- When `dt_speed =3D=3D max_speed`, setting `pcie->max_link_speed =3D dt_sp=
eed`
  reprograms PCIE_SETTING_REG and LNKCTL2 even though hardware defaults
  already match; leaving `pcie->max_link_speed` at 0 when `dt_speed >=3D
  max_speed` matches the "0 for hardware defaults" doc comment from
  patch 1/2.

Thanks,
Priyank


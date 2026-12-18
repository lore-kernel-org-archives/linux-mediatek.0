Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D4C606A33F
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 18:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kH8uHKlL;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nFxJ3xQV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RAdKyxV8oLeuoC1l99q5DNUhTYF1Te71LInyPr4qgy0=; b=kH8uHKlLJBYC5nwihs8sdW41su
	YiJTBKi/DvIVyn0kkiGpAcdqmAm8a0FueEwdvXxAuWRW4VHt/kBm3lAHRKNy1Wfn96Sna2jlp+8Yy
	7qA7lvlbt7jtkWCrhTM+cp7ufhW3Ds3T3zzNMUFx6vNDZKUUC1bRwWpE4+kIbokhRW0Xonv2L80vL
	pX2wnThWnitI0RHpH7MSpV5ivxi/JsvUcmtb4G7PDhGi9VCyKY/CGjLOM8tSrilPEY6M3ZG+oNepL
	NCuqN6Zur56x4NGDs0fXd9QJGNCx8R4MxPzLGnI8SzgoqJn7wtbWjWL5xqreWmIF4Uqt/X1k+Z1pg
	jDgnuaRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecgX-00000003NnG-1Lyv;
	Fri, 18 Dec 2026 18:28:05 +0000
Received: from mail-oi1-x245.google.com ([2607:f8b0:4864:20::245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecgU-00000003NlH-25BB
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 18:28:03 +0000
Received: by mail-oi1-x245.google.com with SMTP id 5614622812f47-4cc89e86e9eso3808694b6e.3
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 10:28:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618481; x=1798223281; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RAdKyxV8oLeuoC1l99q5DNUhTYF1Te71LInyPr4qgy0=;
        b=nFxJ3xQVVUZphzvI5fer+GgptSzg+q9uw5oPBeEFJF0OZ4ZI+8ML8m/kr3bClGyam+
         5/fzhMBhTa4d5xDFEnYKMOqXEvBCPrfoBzVREFrWKFNdlvAnEsF5cV2B9uOsQ445c1pw
         ZBwesvXwW28dUPzzNX+jmzqgRKuaoavld3a3VsQQAyBWCfI3C3QYCU/5+PZlk80vIZzP
         x38Qj1QJsfuUhfOJkoPw7cJI1cCQaOWtgu/Mdkc7G8QjEOEJ1ZUX6WV80uR7Bb8hDcOb
         d52bJ/d/TP4rBuWDbgzFBjxodgoNQo+39pJRNJViDNhdWLvQniBKO97lRIezWPDuxf8Y
         qXEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618481; x=1798223281;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RAdKyxV8oLeuoC1l99q5DNUhTYF1Te71LInyPr4qgy0=;
        b=ZYgsXYpD90Fs57kyaXzgX4Z+yRlNR+w7Nd2dkDiIsMkoiR27i3pD+LoKQBAw+KirG9
         TBfVvQeg7qhArtzPSdWepBUBhrdQzFC+5IJyZcXhM+nQ0rGAMTU65clhQio7HlnpASnK
         lKnIDrOkw8S/1+3XIlAK0XIRPNJdowe4yVp1S8Niui5ELsPgPVDc1Ol55nqwm/uWJ6MV
         BQJ/P4ll094m9LGWPXKpD61UMaLZsjzlyhJUxmdexl4MtzkWuuxPeZuaUssBtHOXVhjO
         xj+5ZQOW35OChNIVcZR0x2Ca6JOsMYPMshTmvNXk1R96GIDun1FOs/sWoKTjXu+AullS
         +0aQ==
X-Forwarded-Encrypted: i=1; AL+hErENj4+zpPZo1KXelO6Zyd6PnhmE2ZrT1SzRfu6QWLZCS8AV+OPs26YaxYOcmYCp3ItJaplO4GwzCnhxUyyhoQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEVNLhwX++lZKf6+VS0ze364hvne16q5kg9bTx1U/LKBO6DovZn
	ltmMAN8XWXfMpKBf5gnuPj1VrK+CnbCzHRyAncL2im0+YE0RLUuvlu5mxO1y/iWvzwF3MPmHoG1
	6pp4yW1VmTv9Z8uKBtj1bxGJq/DwV8j1LWg==
X-Received: from ilec1-n2.prod.google.com ([2002:a05:6e02:6141:20b0:54e:aa51:59c4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4fd2:b0:571:846e:6f08 with SMTP id 5614622812f47-5826efaa8demr5335740b6e.5.1797618480921;
 Fri, 18 Dec 2026 10:28:00 -0800 (PST)
Date: Fri, 18 Dec 2026 18:27:59 +0000
In-Reply-To: <20261218031834.2719139-2-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218031834.2719139-1-yyh94306@gmail.com> <20261218031834.2719139-2-yyh94306@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182759.2254562-1-rathodpriyank@google.com>
Subject: Re: [PATCH 1/2] PCI: mediatek-gen3: Use controller max link speed for
 link training delay
From: Priyank Rathod <rathodpriyank@google.com>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, linux-pci@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, Hans Zhang <18255117159@163.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Bjorn Helgaas <helgaas@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_102802_539673_743042A5 
X-CRM114-Status: UNSURE (   4.53  )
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

A couple of edge cases I spotted in patch 1/2:

- mtk_pcie_get_controller_max_link_speed() returns -EINVAL if
  PCIE_BASE_CFG_SPEED reads 0. Passing that straight into
  pci_host_common_link_train_delay() will evaluate `-EINVAL > 2` as
  false and silently skip the delay. Handling `< 0` explicitly (or
  failing/warning) would make that clear.

- On <= 5.0 GT/s controllers without SKIP_PCIE_RSTB,
  mtk_pcie_devices_power_up() runs msleep(PCIE_T_PVPERL_MS) *before*
  deasserting PCIE_PE_RSTB, and pci_host_common_link_train_delay(<= 2)
  sleeps 0 ms. If the link comes up quickly in readl_poll_timeout(),
  enumeration can start less than 100 ms after PERST# deassertion
  (PCIe r6.0 sec 6.6.1).

Thanks,
Priyank


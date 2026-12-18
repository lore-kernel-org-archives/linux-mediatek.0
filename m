Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DED606A32D
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 07:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ikGRSIu3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNuj8tMC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j7klKhy8RbVtQ2BH+odWG22mAyk5ra15PNSLNktcazs=; b=ikGRSIu3bk/yFjzg89O38pikU0
	FQjwjaLI8myfMSIbUrYWKitCf94/d1zpo+LDQHjtBwC1fXZ2S0rp2OqSSiK6e27kmaPBdyGY3iNFk
	ufGm+/5UUN9o4M08oPz+JfqiTKX0YJqR/+cS2f+2QyPCzesh7PI1uZkQ6sxuXUHniEemvnHSdrmkg
	e260j/NyTpWiuI6Fm8YKCyy+7dxb5Oae35uDyS+oziwlJjSclHm+cXSf4HjQCzpQhNjNPLtH01/U9
	DVojR/4P0n17qRtqc5AA6FyHA2er/H1CHzlhkjj2b7LZtABNsv+16fbfMdKz3924hSCRcuaIzCF02
	6Afxg+Ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSJX-00000001Slt-1ZAM;
	Fri, 18 Dec 2026 07:23:39 +0000
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSJT-00000001Sjg-2DeC
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 07:23:38 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-ce1b324c772so923189a12.2
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 23:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797578612; x=1798183412; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j7klKhy8RbVtQ2BH+odWG22mAyk5ra15PNSLNktcazs=;
        b=iNuj8tMC0GIA2xX4OTVo5n2dTeQ+LJZlBoMcjVg7RYMYCSUL943C/YUWPqgro3i/zS
         cdjDkPOr+sd4zLTnLGf9K+uYggcW5QE2iV57UBJQKIovM244Huqe7sQaJ0XdJ5kjuRa1
         0DY1Mkkoa8OrgxnVDfYsyK63Fl9kCwyYYJdVZzv95a4ZK9lG3A0YQSqME4jFZt8cbQam
         criCfd+zKfY++7lmI2JR7gV3cuG0zD7f6yuzz5Jt4RCNaOSg+nYzEHtspEKdrc3Wc3HK
         3UnhiFocufXB4x8nZfcsAUsLjooAXotxjBt8g3wWrhoQYhBjPb0WIHV1sVGUPJjfbXnE
         JSHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578612; x=1798183412;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j7klKhy8RbVtQ2BH+odWG22mAyk5ra15PNSLNktcazs=;
        b=iUSviKB0jIbLsKmQKpOXuFreJAWT59oUtGzgYOV+dkF4DxIY5/R1rtenUPZfA6/bRv
         1iPkjkJzux3WjmnSomgrhoGTkHGsXG4rC3/FYnVVkw+/25Q4Jt3uVV6V2XW5+I8fpyxB
         2P3m7vt45w/m+4Xai2JfO9jyhO5ULG+wgCy6Ab6VFHBXfvad4KYiMXhkmUvpLXO/gTM7
         miejaL9/Zd+L37xzZni0LIDInVe7ibnjSwVy9aSml+/LXkfxvyBj2XBxc1ta0fHJaBSt
         20Z7HKjhZAIgp9rDkQ3HS+rigR396oEV/oD3xDDaRPVFyQuxmM98MSgKza/l2b6AXZ2Q
         iLcQ==
X-Forwarded-Encrypted: i=1; AL+hErEKdKZVEzz1ItHKaeZJhHR7dKAW5DJj/4upXHg/0kdtuOSgX0isdajkh0MH5Y5EtJ0nauwNWv1SeypDYDHDbg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFFqkPu8JgokN9suYIyO3b+gqON/9WU/PgEYNIFOHnjCBZC1O4B
	bXLQIaEa5FW1NPoHtnsTw+pmdUm+IFVanT9094SCDiwsrZjlxcGZJeHF
X-Gm-Gg: AZFdTZev6NKde+j1uMO/RTHdzsFMgqN+avNDFx0ulT/+3xRusvt8pk1tjRKCWIEhBrO
	zJsg7X9+KSXUJpbyYqEOJ+kYyGyUghNCkpKrLrvOYPBdk/ffhG+Gk83E7DB5uIK9Rw6qQmvnkp3
	HT+Y86BXuD9Zd91CEKlqvMYWvwb2V89+045kMxOUDzT0sWoljKQeC3B3AHxAm2NEerKwB7RFTaW
	PKFtX3A8j4vWztdd9iTKSFGavu5XmciiYymJb4TCOLGg2b+SheS6foDEmTnndaaL1ogeY7uvP2y
	vSE6zyZ2/PDNmNixevnyrI/17moBCoDMvN3lDZbkr2qoKs1PqtZwp/uC7ybP4yXcrEYGyBsIkgq
	WGbR+Iwq/J63/aiXLiM3Se7LSmJFpC3mA7eyTQ6hDtCxXy3ug3XQPEai0lYnA65h/K8FtI+SGq6
	5fDJoWreHAmJ32wlvCWcMiWEUhZrztBGQCYXtaYA8uQWmPOKZDj3Er+jMwkglQUFHnndg88mEh/
	PYlblvSvO+4YGKOb1Vm/nCEX2EErGvZPM2PLmpta5T3rPrH7bmQaG36MfiAAfevY/GwXjEcHJPG
	KTivtbmi6TbeBDfZyfxdihgle70n5c7NsCkfMCZdZQzGbgGSqq6SX7r6pwUkw6Pcs0stbUjwtMf
	YJvUX0DBrl2VEMV86D5AxI9lWq6KIWnOLJ+cSmDHKewOMEhpIuZEq16RErhqlGBteNdQ=
X-Received: by 2002:a05:6a21:8a92:b0:3fb:2086:9060 with SMTP id adf61e73a8af0-429e85a8b97mr5051646637.12.1797578611750;
        Thu, 17 Dec 2026 23:23:31 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm7945754a12.7.2026.12.17.23.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:23:31 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>
Cc: Tiffany Lin <tiffany.lin@mediatek.com>,
 Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
 Yunfei Dong <yunfei.dong@mediatek.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] media: mediatek: vcodec: avoid dereferencing
 unvalidated vpu pointers in IPI handlers
In-Reply-To: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn>
References: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn>
Date: Fri, 18 Dec 2026 15:23:26 +0800
Message-ID: <179757860666.3168229.969475411157155499@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_232335_656375_65993D7E 
X-CRM114-Status: GOOD (  11.56  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Juntao,

I was looking at the same IPI handlers and saw your series on the list.
Your two patches cleanly fix the immediate unvalidated-pointer
dereference and the missing common header length check, so I am holding
off on sending a duplicate series.

While reading vdec_vpu_if.c and venc_vpu_if.c on top of your v1 patches
and testing them in QEMU (KASAN + lockdep, using a virtual firmware shim
injecting late IPIs via irq_work; no physical MediaTek hardware), two
related lifetime gaps still remain in the driver:

1. Stale ctx->vpu_inst on init failure and deinit:
   Both vpu_dec_init() and vpu_enc_init() set vpu->ctx->vpu_inst = vpu
   early, before mtk_vcodec_fw_ipi_register(), vcodec/vpu send, and
   vpu->vsi validation, and never clear ctx->vpu_inst on error paths or
   in vpu_dec_deinit() / vpu_enc_deinit(), while codec callers kfree()
   the containing instance.  Because ctx can remain on dev->ctx_list
   (while the V4L2 fd stays open after an init failure, or during
   fops_vcodec_release() before list_del_init(&ctx->list)), a stale
   pointer still matches ctx->vpu_inst == vpu in
   vpu_{dec,enc}_check_ap_inst().  Under our QEMU harness with an
   injected late IPI after failed init, KASAN still reports a
   slab-use-after-free in both vpu_dec_ipi_handler() and
   vpu_enc_ipi_handler() with v1 applied.  This demonstrates a gap under
   the injected late-IPI model; I have not established whether physical
   MediaTek firmware can deliver that sequence after failed
   initialization.

2. Validation-to-use TOCTOU after dev_ctx_lock is released:
   vpu_{dec,enc}_check_ap_inst() drops dev->dev_ctx_lock before
   returning, so a concurrent vpu_{dec,enc}_deinit() + kfree(inst) can
   free vpu while vpu_{dec,enc}_ipi_handler() is still accessing it.

Because mtk_vcodec_fw_ipi_register() and mtk_vcodec_fw_ipi_send() can
sleep/wait for firmware responses, a spinlock cannot simply be held
across initialization or deinit sends.  Closing both windows cleanly
means coordinating four pieces together:
- publishing the instance before sending INIT;
- synchronizing lookup/validation with full IPI handler use (both VPU
  and SCP map_dm_addr() implementations only do non-sleeping pointer
  arithmetic, and the handler runs in IRQ context on MT8173);
- revoking/clearing the published reference on every init error path and
  during deinit; and
- ensuring any in-flight IPI handler has finished before the instance is
  freed.

I also noticed your recent MDP patch replacing the raw ap_inst pointer
with an XArray handle and holding the XArray IRQ lock across callback
lookup and access [1].  Either a similar handle/IRQ-lock scheme or
short dev_ctx_lock-synchronized publish/revoke paired with holding the
lock across handler lookup and use would satisfy these constraints.

Two small side notes while looking at the error paths:
- Using dev_err_ratelimited() (or pr_err_ratelimited()) for invalid
  length / invalid instance logs avoids console flooding in IRQ context
  if firmware misbehaves.
- handle_init_ack_msg(), handle_get_param_msg_ack(),
  handle_enc_init_msg(), and handle_enc_encode_msg() cast data to
  larger message structs than sizeof(*msg), so checking per-msg_id
  lengths may also be worth considering if you spin a v2.

Would you like to fold the instance lifetime synchronization into a v2
of your series, or would you prefer a follow-up patch once your v1 is
picked up?

[1] https://lore.kernel.org/r/20261215155953.95829-1-hujt25@mail2.sysu.edu.cn

(Note: analysis and QEMU harness assisted by AI; all code and results
reviewed by the author.)

Regards,
Yaohan Li

